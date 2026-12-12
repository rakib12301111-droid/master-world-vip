-- Disposable-only tests for role queues, OWNER review and server-validated earnings.
do $$
declare t text;
begin
 foreach t in array array['role_task_queue','role_task_submissions','role_earnings_ledger'] loop
  if not coalesce((select relrowsecurity and relforcerowsecurity from pg_class where oid=format('public.%I',t)::regclass),false) then
   raise exception 'RLS not enabled and forced on %',t;
  end if;
  if has_table_privilege('anon',format('public.%I',t),'SELECT')
     or has_table_privilege('authenticated',format('public.%I',t),'SELECT')
     or has_table_privilege('authenticated',format('public.%I',t),'INSERT') then
   raise exception 'Browser role can access protected table %',t;
  end if;
  if not has_table_privilege('service_role',format('public.%I',t),'SELECT')
     or not has_table_privilege('service_role',format('public.%I',t),'INSERT') then
   raise exception 'service_role missing table access %',t;
  end if;
 end loop;
 if has_function_privilege('authenticated','mwvip_private.claim_role_task(uuid,text)','EXECUTE')
    or has_function_privilege('anon','mwvip_private.claim_role_task(uuid,text)','EXECUTE')
    or not has_function_privilege('service_role','mwvip_private.claim_role_task(uuid,text)','EXECUTE') then
  raise exception 'claim RPC grants are not service_role-only';
 end if;
end $$;

insert into public.role_task_queue(task_code,title,description,eligible_role,status,funding_status,reward_amount,currency)
values
 ('OWNER-001','OWNER sandbox work','Test OWNER queue claim','OWNER','queued','verified',100,'BDT'),
 ('ADMIN-001','ADMIN sandbox work','Test ADMIN queue claim','ADMIN','queued','verified',100,'BDT'),
 ('MEMBER-001','MEMBER sandbox work','Test MEMBER queue claim','MEMBER','queued','verified',100,'BDT'),
 ('MEMBER-UNFUNDED','Unfunded task','Must never be claimable','MEMBER','queued','unfunded',0,'BDT');

set role service_role;
do $$
declare r record; member_task uuid;
begin
 select * into r from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000001','OWNER');
 if r.task_code <> 'OWNER-001' then raise exception 'OWNER queue claim failed'; end if;
 select * into r from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000003','MEMBER');
 if r.task_code <> 'MEMBER-001' then raise exception 'MEMBER queue claim failed'; end if;
 member_task := r.task_id;

 delete from public.admin_permission_scopes
  where admin_user_id='10000000-0000-4000-8000-000000000002' and scope_code='work.execute';
 begin
  perform * from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000002','ADMIN');
  raise exception 'TEST_SENTINEL: ADMIN claimed without work.execute';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('work.execute' in sqlerrm)=0 then raise; end if;
 end;
 insert into public.admin_permission_scopes(admin_user_id,scope_code,granted_by)
 values ('10000000-0000-4000-8000-000000000002','work.execute','10000000-0000-4000-8000-000000000001');
 select * into r from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000002','ADMIN');
 if r.task_code <> 'ADMIN-001' then raise exception 'ADMIN claim after OWNER scope grant failed'; end if;

 begin
  insert into public.role_earnings_ledger(task_id,user_id,role_snapshot,amount,currency,funding_verified,approval_verified,payout_status)
  values(member_task,'10000000-0000-4000-8000-000000000003','MEMBER',100,'BDT',true,true,'eligible_unpaid');
  raise exception 'TEST_SENTINEL: premature earnings posted before OWNER review';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('approved' in sqlerrm)=0 and position('OWNER' in sqlerrm)=0 then raise; end if;
 end;

 begin
  insert into public.role_task_submissions(task_id,submitted_by,submitter_role,result_summary)
  values(member_task,'10000000-0000-4000-8000-000000000003','ADMIN','Forged role submission');
  raise exception 'TEST_SENTINEL: mismatched role submission accepted';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('assigned task and role' in sqlerrm)=0 then raise; end if;
 end;

 insert into public.role_task_submissions(task_id,submitted_by,submitter_role,result_summary,evidence)
 values(member_task,'10000000-0000-4000-8000-000000000003','MEMBER','Disposable result submitted','{"proof":"fixture-only"}');
 if (select status from public.role_task_queue where id=member_task) <> 'submitted' then
  raise exception 'Submission did not advance task state';
 end if;

 begin
  update public.role_task_submissions
   set review_status='approved',reviewed_by='10000000-0000-4000-8000-000000000002',reviewed_at=now()
   where task_id=member_task;
  raise exception 'TEST_SENTINEL: ADMIN reviewed task';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('OWNER' in sqlerrm)=0 then raise; end if;
 end;

 update public.role_task_submissions
  set review_status='approved',reviewed_by='10000000-0000-4000-8000-000000000001',
      reviewed_at=now(),review_note='OWNER-approved disposable fixture'
  where task_id=member_task;
 if (select status from public.role_task_queue where id=member_task) <> 'approved' then
  raise exception 'OWNER approval did not advance task state';
 end if;

 begin
  insert into public.role_earnings_ledger(task_id,user_id,role_snapshot,amount,currency,funding_verified,approval_verified,payout_status)
  values(member_task,'10000000-0000-4000-8000-000000000003', 'MEMBER',99,'BDT',false,false,'eligible_unpaid');
  raise exception 'TEST_SENTINEL: mismatched earnings amount accepted';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('match' in sqlerrm)=0 then raise; end if;
 end;

 insert into public.role_earnings_ledger(task_id,user_id,role_snapshot,amount,currency,funding_verified,approval_verified,payout_status)
 values(member_task,'10000000-0000-4000-8000-000000000003','MEMBER',100,'BDT',false,false,'eligible_unpaid');
 if not exists(select 1 from public.role_earnings_ledger where task_id=member_task
  and funding_verified and approval_verified and payout_status='eligible_unpaid') then
  raise exception 'Validated accrual evidence was not recorded';
 end if;

 begin
  update public.role_earnings_ledger set amount=1 where task_id=member_task;
  raise exception 'TEST_SENTINEL: earnings ledger update accepted';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('append-only' in sqlerrm)=0 then raise; end if;
 end;
 begin
  delete from public.role_earnings_ledger where task_id=member_task;
  raise exception 'TEST_SENTINEL: earnings ledger delete accepted';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('append-only' in sqlerrm)=0 then raise; end if;
 end;

 if exists(select 1 from public.role_task_queue where task_code='MEMBER-UNFUNDED' and status<>'queued') then
  raise exception 'Unfunded task was claimed';
 end if;
end $$;
reset role;
select 'PASS: OWNER/ADMIN/MEMBER role queues, ADMIN work.execute gate, funded-only claims, role-matched submissions, OWNER-only review, immutable validated accrual ledger, private RLS/grants.' as result;
