\set ON_ERROR_STOP on

-- Runs only on the restored disposable PostgreSQL database.
-- No live Supabase URL, secrets, customer data, wallet payouts or payment providers.

do $schema_check$
begin
  if to_regclass('public.member_referral_codes') is null
     or to_regclass('public.referrals') is null then
    raise exception 'Tracking tables are missing';
  end if;

  if to_regclass('public.referral_reward_settings') is not null
     or to_regclass('public.referral_reward_fundings') is not null
     or to_regprocedure('public.set_referral_rewards_enabled(boolean)') is not null
     or to_regprocedure('public.process_eligible_referrals()') is not null
     or to_regprocedure('mwvip_private.add_confirmed_referral_funding(numeric,text,uuid)') is not null then
    raise exception 'Referral Bonus object unexpectedly exists';
  end if;

  if not exists (
    select 1 from pg_class
    where oid = 'public.member_referral_codes'::regclass
      and relrowsecurity and relforcerowsecurity
  ) or not exists (
    select 1 from pg_class
    where oid = 'public.referrals'::regclass
      and relrowsecurity and relforcerowsecurity
  ) then
    raise exception 'Referral tracking RLS is not enabled and forced';
  end if;

  if has_table_privilege('anon','public.member_referral_codes','SELECT')
     or has_table_privilege('anon','public.referrals','SELECT')
     or has_table_privilege('authenticated','public.member_referral_codes','INSERT')
     or has_table_privilege('authenticated','public.member_referral_codes','UPDATE')
     or has_table_privilege('authenticated','public.referrals','INSERT')
     or has_table_privilege('authenticated','public.referrals','UPDATE')
     or has_table_privilege('authenticated','public.referrals','DELETE') then
    raise exception 'Referral table grants are broader than intended';
  end if;

  if not has_table_privilege('authenticated','public.member_referral_codes','SELECT')
     or not has_table_privilege('authenticated','public.referrals','SELECT')
     or not has_table_privilege('service_role','public.referrals','INSERT') then
    raise exception 'Referral table grants are missing';
  end if;

  if has_function_privilege('anon','public.get_my_referral_code()','EXECUTE')
     or not has_function_privilege('authenticated','public.get_my_referral_code()','EXECUTE')
     or has_function_privilege('authenticated','mwvip_private.attribute_new_referral()','EXECUTE') then
    raise exception 'Referral RPC/trigger function grants are incorrect';
  end if;

  if to_regclass('public.wallet_ledger') is null then
    raise exception 'Wallet ledger baseline is missing';
  end if;
end;
$schema_check$;

-- Fixed, disposable role fixtures.
insert into auth.users(id,email,raw_user_meta_data) values
 ('30000000-0000-4000-8000-000000000001','owner-preview@example.invalid','{}'::jsonb),
 ('30000000-0000-4000-8000-000000000002','admin-preview@example.invalid','{}'::jsonb),
 ('30000000-0000-4000-8000-000000000003','member-preview@example.invalid','{}'::jsonb),
 ('30000000-0000-4000-8000-000000000004','other-member-preview@example.invalid','{}'::jsonb);

insert into public.user_roles(user_id,role) values
 ('30000000-0000-4000-8000-000000000001','OWNER'),
 ('30000000-0000-4000-8000-000000000002','ADMIN'),
 ('30000000-0000-4000-8000-000000000003','MEMBER'),
 ('30000000-0000-4000-8000-000000000004','MEMBER');

insert into public.profiles(user_id,display_name) values
 ('30000000-0000-4000-8000-000000000001','Preview Owner'),
 ('30000000-0000-4000-8000-000000000002','Preview Admin'),
 ('30000000-0000-4000-8000-000000000003','Preview Member'),
 ('30000000-0000-4000-8000-000000000004','Other Preview Member');

-- Only a MEMBER can create/retrieve a referral code; repeated calls are idempotent.
set role authenticated;
select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000003',false);
select public.get_my_referral_code() as member_referral_code \gset
select case
  when public.get_my_referral_code() = :'member_referral_code' then 'PASS: referral code is stable'
  else 1/0::text
end;
reset role;

-- Owner and Admin must not obtain a Member referral code.
set role authenticated;
select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000001',false);
do $owner_code_denied$
begin
  begin
    perform public.get_my_referral_code();
    raise exception 'OWNER unexpectedly received a Member referral code';
  exception when raise_exception then
    if sqlerrm = 'OWNER unexpectedly received a Member referral code' then raise; end if;
    if position('Only MEMBER' in sqlerrm) = 0 then raise; end if;
  end;
end;
$owner_code_denied$;
select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000002',false);
do $admin_code_denied$
begin
  begin
    perform public.get_my_referral_code();
    raise exception 'ADMIN unexpectedly received a Member referral code';
  exception when raise_exception then
    if sqlerrm = 'ADMIN unexpectedly received a Member referral code' then raise; end if;
    if position('Only MEMBER' in sqlerrm) = 0 then raise; end if;
  end;
end;
$admin_code_denied$;
reset role;

-- A new Auth user with a valid code is attributed to the Member referrer.
insert into auth.users(id,email,raw_user_meta_data) values (
 '30000000-0000-4000-8000-000000000005',
 'referred-preview@example.invalid',
 jsonb_build_object('referral_code', :'member_referral_code')
);
insert into public.user_roles(user_id,role)
values ('30000000-0000-4000-8000-000000000005','MEMBER');

-- Invalid codes are ignored, and the tracking process never credits a wallet.
insert into auth.users(id,email,raw_user_meta_data) values (
 '30000000-0000-4000-8000-000000000006',
 'invalid-referral-preview@example.invalid',
 jsonb_build_object('referral_code','NOT-A-VALID-CODE')
);
insert into public.user_roles(user_id,role)
values ('30000000-0000-4000-8000-000000000006','MEMBER');

do $attribution_check$
begin
  if (select count(*) from public.referrals
      where referrer_id='30000000-0000-4000-8000-000000000003'
        and referred_user_id='30000000-0000-4000-8000-000000000005') <> 1 then
    raise exception 'Valid referral attribution was not recorded exactly once';
  end if;
  if exists (select 1 from public.referrals
             where referred_user_id='30000000-0000-4000-8000-000000000006') then
    raise exception 'Invalid referral code created an attribution';
  end if;
  if exists (select 1 from public.wallet_ledger
             where source_type ilike 'referral%') then
    raise exception 'Referral tracking created a wallet ledger entry';
  end if;
end;
$attribution_check$;

-- RLS: only the referring Member sees their own code and attributed referrals.
set role authenticated;
select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000003',false);
do $member_visibility$
begin
  if (select count(*) from public.member_referral_codes) <> 1
     or (select count(*) from public.referrals) <> 1 then
    raise exception 'Referring Member cannot see exactly their own tracking rows';
  end if;
  if (select count(*) from public.profiles) <> 1 then
    raise exception 'Member profile RLS exposes another user or hides own profile';
  end if;
end;
$member_visibility$;

select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000004',false);
do $other_member_visibility$
begin
  if (select count(*) from public.member_referral_codes) <> 0
     or (select count(*) from public.referrals) <> 0
     or (select count(*) from public.profiles) <> 1 then
    raise exception 'Member can see another Member referral data or profile';
  end if;
end;
$other_member_visibility$;

select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000002',false);
do $admin_visibility$
begin
  if (select count(*) from public.member_referral_codes) <> 0
     or (select count(*) from public.referrals) <> 0 then
    raise exception 'ADMIN can see another user referral data';
  end if;
end;
$admin_visibility$;

select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000001',false);
do $owner_visibility$
begin
  if (select count(*) from public.member_referral_codes) <> 0
     or (select count(*) from public.referrals) <> 0 then
    raise exception 'OWNER can see Member-private referral tracking rows directly';
  end if;
end;
$owner_visibility$;
reset role;

-- Verify 20261204073000 Owner-managed ADMIN scopes still work after the out-of-order migrations.
set role authenticated;
select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000001',false);
select public.owner_manage_admin_permission_scope(
 '30000000-0000-4000-8000-000000000002','orders.read',true
);
do $owner_scope_check$
begin
  if public.current_admin_permission_scopes() <> array['*']::text[] then
    raise exception 'OWNER scope view is incorrect';
  end if;
end;
$owner_scope_check$;

select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000002',false);
do $admin_scope_check$
begin
  if public.current_admin_permission_scopes() <> array['orders.read']::text[] then
    raise exception 'ADMIN scope view is incorrect';
  end if;
  begin
    perform public.owner_manage_admin_permission_scope(
      '30000000-0000-4000-8000-000000000002','wallet.read',true
    );
    raise exception 'ADMIN unexpectedly changed their own permissions';
  exception when raise_exception then
    if sqlerrm = 'ADMIN unexpectedly changed their own permissions' then raise; end if;
    if position('Only OWNER' in sqlerrm) = 0 then raise; end if;
  end;
end;
$admin_scope_check$;

select set_config('request.jwt.claim.sub','30000000-0000-4000-8000-000000000003',false);
do $member_scope_check$
begin
  if cardinality(public.current_admin_permission_scopes()) <> 0 then
    raise exception 'MEMBER unexpectedly received ADMIN scopes';
  end if;
end;
$member_scope_check$;
reset role;

-- Cross-table security and restored-schema checks.
do $rbac_check$
begin
  if has_table_privilege('authenticated','public.user_roles','SELECT')
     or has_table_privilege('authenticated','public.admin_permission_scopes','SELECT')
     or has_table_privilege('authenticated','public.work_entitlements','SELECT')
     or has_table_privilege('authenticated','public.owner_work_config','SELECT') then
    raise exception 'Authenticated browser role has direct access to protected role/entitlement tables';
  end if;
  if not exists (
    select 1 from pg_class
    where oid='public.admin_permission_scopes'::regclass
      and relrowsecurity and relforcerowsecurity
  ) then
    raise exception 'Admin permission scope RLS is not enabled and forced';
  end if;
  if not exists (
    select 1 from pg_class
    where oid='public.work_entitlements'::regclass
      and relrowsecurity and relforcerowsecurity
  ) then
    raise exception 'Work entitlement RLS is not enabled and forced';
  end if;
  if not exists (
    select 1 from pg_class
    where oid='public.owner_work_config'::regclass
      and relrowsecurity and relforcerowsecurity
  ) then
    raise exception 'Owner work config RLS is not enabled and forced';
  end if;
  if exists (
    select 1 from pg_proc
    where pronamespace='public'::regnamespace
      and proname in ('set_referral_rewards_enabled','process_eligible_referrals')
  ) then
    raise exception 'Referral reward processor is still present';
  end if;
end;
$rbac_check$;

select 'PASS: tracking-only referral attribution; no bonus/funding/wallet credit; restored schema, RLS and OWNER/ADMIN/MEMBER permission checks.' as restored_database_verification;
