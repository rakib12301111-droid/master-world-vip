\set ON_ERROR_STOP on
-- Disposable-only fixtures for the three-role persistent queue foundation.
insert into auth.users(id,email) values
 ('10000000-0000-4000-8000-000000000001','owner@example.invalid'),
 ('10000000-0000-4000-8000-000000000002','admin@example.invalid'),
 ('10000000-0000-4000-8000-000000000003','member@example.invalid');
insert into public.user_roles(user_id,role) values
 ('10000000-0000-4000-8000-000000000001','OWNER'),
 ('10000000-0000-4000-8000-000000000002','ADMIN'),
 ('10000000-0000-4000-8000-000000000003','MEMBER');
insert into public.admin_permission_scopes(admin_user_id,scope_code,granted_by)
 values ('10000000-0000-4000-8000-000000000002','work.read','10000000-0000-4000-8000-000000000001');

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
declare r record;
begin
 select * into r from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000001','OWNER');
 if r.task_code <> 'OWNER-001' then raise exception 'OWNER queue claim failed'; end if;
 select * into r from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000003','MEMBER');
 if r.task_code <> 'MEMBER-001' then raise exception 'MEMBER queue claim failed'; end if;
 begin
  perform * from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000002','ADMIN');
  raise exception 'ADMIN claimed work without work.execute scope';
 exception when raise_exception then
  if sqlerrm='ADMIN claimed work without work.execute scope' then raise; end if;
  if position('work.execute' in sqlerrm)=0 then raise; end if;
 end;
 insert into public.admin_permission_scopes(admin_user_id,scope_code,granted_by)
 values ('10000000-0000-4000-8000-000000000002','work.execute','10000000-0000-4000-8000-000000000001');
 select * into r from mwvip_private.claim_role_task('10000000-0000-4000-8000-000000000002','ADMIN');
 if r.task_code <> 'ADMIN-001' then raise exception 'ADMIN claim after OWNER scope grant failed'; end if;
 if exists(select 1 from public.role_task_queue where task_code='MEMBER-UNFUNDED' and status<>'queued') then
  raise exception 'Unfunded task was claimed';
 end if;
 insert into public.role_task_submissions(task_id,submitted_by,submitter_role,result_summary)
 select id,'10000000-0000-4000-8000-000000000003','MEMBER','Disposable result submitted'
 from public.role_task_queue where task_code='MEMBER-001';
 update public.role_task_submissions set review_status='approved',
 reviewed_by='10000000-0000-4000-8000-000000000001',reviewed_at=now()
 where task_id=(select id from public.role_task_queue where task_code='MEMBER-001');
 insert into public.role_earnings_ledger(task_id,user_id,role_snapshot,amount,currency,funding_verified,approval_verified,payout_status)
 select q.id,q.assigned_user_id,q.eligible_role,q.reward_amount,q.currency,true,true,'eligible_unpaid'
 from public.role_task_queue q where q.task_code='MEMBER-001'
 and exists(select 1 from public.role_task_submissions s where s.task_id=q.id and s.review_status='approved');
 if (select count(*) from public.role_earnings_ledger)<>1 then raise exception 'Per-user accrual evidence not recorded'; end if;
end $$;
reset role;

do $$
begin
 begin
  insert into public.role_earnings_ledger(task_id,user_id,role_snapshot,amount,currency,funding_verified,approval_verified,payout_status)
  select id,'10000000-0000-4000-8000-000000000003','MEMBER',1,'BDT',false,false,'eligible_unpaid'
  from public.role_task_queue where task_code='MEMBER-UNFUNDED';
  raise exception 'Unfunded earnings were incorrectly made payable';
 exception when check_violation then null;
 end;
 if (select count(*) from public.role_earnings_ledger where payout_status='eligible_unpaid')<>1 then
  raise exception 'Unexpected payable ledger count';
 end if;
end $$;
select 'PASS: role-separated persistent queues, OWNER/ADMIN/MEMBER claim, ADMIN work.execute gate, unfunded task exclusion, submission/review, private RLS/grants and per-user non-wallet accrual evidence.' as result;
