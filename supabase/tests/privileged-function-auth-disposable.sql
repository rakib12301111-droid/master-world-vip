-- Disposable-only authorization tests for privileged OWNER RPCs.
insert into auth.users(id,email) values
 ('10000000-0000-4000-8000-000000000001','owner@example.invalid'),
 ('10000000-0000-4000-8000-000000000002','admin@example.invalid'),
 ('10000000-0000-4000-8000-000000000003','member@example.invalid');
insert into public.user_roles(user_id,role) values
 ('10000000-0000-4000-8000-000000000001','OWNER'),
 ('10000000-0000-4000-8000-000000000002','ADMIN'),
 ('10000000-0000-4000-8000-000000000003','MEMBER');
insert into public.admin_permission_scopes(admin_user_id,scope_code,granted_by) values
 ('10000000-0000-4000-8000-000000000002','work.read','10000000-0000-4000-8000-000000000001'),
 ('10000000-0000-4000-8000-000000000002','ads.read','10000000-0000-4000-8000-000000000001'),
 ('10000000-0000-4000-8000-000000000002','orders.read','10000000-0000-4000-8000-000000000001'),
 ('10000000-0000-4000-8000-000000000002','subscriptions.read','10000000-0000-4000-8000-000000000001'),
 ('10000000-0000-4000-8000-000000000002','integrations.read','10000000-0000-4000-8000-000000000001');

do $$
declare f text;
begin
 foreach f in array array[
  'public.current_admin_permission_scopes()',
  'public.owner_list_admin_permission_scopes()',
  'public.owner_manage_admin_permission_scope(uuid,text,boolean)',
  'public.set_designated_free_admin(uuid,bigint,uuid)'
 ] loop
  if has_function_privilege('anon',f,'EXECUTE') then raise exception 'anon can execute %',f; end if;
  if not has_function_privilege('authenticated',f,'EXECUTE') then raise exception 'authenticated RPC missing %',f; end if;
 end loop;
end $$;

set role authenticated;
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000001',false);
do $$
declare scopes text[];
begin
 scopes := public.current_admin_permission_scopes();
 if scopes <> array['*']::text[] then raise exception 'OWNER scope view is incorrect'; end if;
 if (select count(*) from public.owner_list_admin_permission_scopes()) <> 5 then
  raise exception 'OWNER scope inventory failed';
 end if;
 if not public.owner_manage_admin_permission_scope(
  '10000000-0000-4000-8000-000000000002','work.execute',true
 ) then raise exception 'OWNER could not grant work.execute'; end if;
 if not exists(select 1 from public.admin_permission_scopes
  where admin_user_id='10000000-0000-4000-8000-000000000002' and scope_code='work.execute'
  and granted_by='10000000-0000-4000-8000-000000000001') then
  raise exception 'OWNER grant attribution failed';
 end if;
 if public.set_designated_free_admin(
  '10000000-0000-4000-8000-000000000002',25,
  '10000000-0000-4000-8000-000000000001'
 ) is distinct from null then null; end if;
end $$;
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000002',false);
do $$
declare scopes text[];
begin
 scopes := public.current_admin_permission_scopes();
 if not (scopes @> array['work.read','ads.read','orders.read','subscriptions.read','integrations.read','work.execute']::text[]) then
  raise exception 'ADMIN scope view omitted OWNER-granted permissions';
 end if;
 begin
  perform * from public.owner_list_admin_permission_scopes();
  raise exception 'TEST_SENTINEL: ADMIN listed OWNER scopes';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('OWNER' in sqlerrm)=0 then raise; end if;
 end;
 begin
  perform public.owner_manage_admin_permission_scope(
   '10000000-0000-4000-8000-000000000002','wallet.read',true
  );
  raise exception 'TEST_SENTINEL: ADMIN managed scopes';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('OWNER' in sqlerrm)=0 then raise; end if;
 end;
 begin
  perform public.set_designated_free_admin(
   '10000000-0000-4000-8000-000000000002',25,
   '10000000-0000-4000-8000-000000000002'
  );
  raise exception 'TEST_SENTINEL: ADMIN configured Free Admin';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('OWNER' in sqlerrm)=0 then raise; end if;
 end;
end $$;
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000003',false);
do $$
declare scopes text[];
begin
 scopes := public.current_admin_permission_scopes();
 if cardinality(scopes) <> 0 then raise exception 'MEMBER received ADMIN scopes'; end if;
 begin
  perform public.owner_manage_admin_permission_scope(
   '10000000-0000-4000-8000-000000000002','wallet.read',true
  );
  raise exception 'TEST_SENTINEL: MEMBER managed scopes';
 exception when raise_exception then
  if sqlerrm like 'TEST_SENTINEL:%' then raise; end if;
  if position('OWNER' in sqlerrm)=0 then raise; end if;
 end;
end $$;
reset role;
select 'PASS: four privileged RPCs are not PUBLIC/anon callable; OWNER-only list/manage/designated-admin checks; ADMIN sees only explicit scopes; MEMBER sees none.' as result;
