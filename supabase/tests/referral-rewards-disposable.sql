\\set ON_ERROR_STOP on
-- This test runs only against an isolated PostgreSQL 17 service.
insert into auth.users(id,email,raw_user_meta_data,created_at,confirmed_at,banned_until) values
 ('20000000-0000-4000-8000-000000000001','owner@example.invalid','{}',now(),now(),null),
 ('20000000-0000-4000-8000-000000000002','member@example.invalid','{}',now(),now(),null);
insert into public.user_roles(user_id,role) values
 ('20000000-0000-4000-8000-000000000001','OWNER'),
 ('20000000-0000-4000-8000-000000000002','MEMBER');

-- Generate the Member referral code through the authenticated RPC.
set role authenticated;
select set_config('request.jwt.claim.sub','20000000-0000-4000-8000-000000000002',false);
create temporary table generated_referral_code as
select public.get_my_referral_code() as code;
reset role;

do $$
begin
 if not exists(select 1 from generated_referral_code where code ~ '^MW[0-9A-F]{10}$') then
   raise exception 'Member referral code RPC did not return a valid code';
 end if;
 if (select rewards_enabled from public.referral_reward_settings where singleton=true) then
   raise exception 'Referral rewards must default OFF';
 end if;
 if not (select relrowsecurity and relforcerowsecurity from pg_class where oid='public.member_referral_codes'::regclass)
 or not (select relrowsecurity and relforcerowsecurity from pg_class where oid='public.referrals'::regclass)
 or not (select relrowsecurity and relforcerowsecurity from pg_class where oid='public.referral_reward_settings'::regclass)
 or not (select relrowsecurity and relforcerowsecurity from pg_class where oid='public.referral_reward_fundings'::regclass) then
   raise exception 'Referral table RLS is not enabled and forced';
 end if;
 if has_table_privilege('anon','public.referrals','SELECT')
 or has_table_privilege('authenticated','public.referrals','SELECT')
 or has_table_privilege('authenticated','public.referral_reward_fundings','INSERT') then
   raise exception 'Browser roles have unexpected referral table access';
 end if;
 if not has_table_privilege('service_role','public.referrals','INSERT') then
   raise exception 'service_role lacks required referral table access';
 end if;
 if has_function_privilege('anon','public.process_eligible_referrals()','EXECUTE')
 or has_function_privilege('authenticated','public.process_eligible_referrals()','EXECUTE')
 or not has_function_privilege('service_role','public.process_eligible_referrals()','EXECUTE') then
   raise exception 'Referral processor is not service_role-only';
 end if;
end $$;

-- The auth.users trigger records attribution but must not pay anything.
insert into auth.users(id,email,raw_user_meta_data,created_at,confirmed_at,banned_until)
select '20000000-0000-4000-8000-000000000003','referred@example.invalid',
       jsonb_build_object('referral_code',code),now(),now(),null
from generated_referral_code;

do $$
begin
 if not exists(select 1 from public.referrals where referred_user_id='20000000-0000-4000-8000-000000000003'
               and referrer_id='20000000-0000-4000-8000-000000000002') then
   raise exception 'Auth referral attribution trigger did not create referral';
 end if;
 if exists(select 1 from public.wallet_ledger) then
   raise exception 'Referral attribution unexpectedly created wallet ledger rows';
 end if;
end $$;

-- Even OWNER cannot enable rewards without two funded rewards in the reserve.
set role authenticated;
select set_config('request.jwt.claim.sub','20000000-0000-4000-8000-000000000001',false);
do $$
begin
 begin
  perform public.set_referral_rewards_enabled(true);
  raise exception 'Referral rewards enabled without funding';
 exception when raise_exception then
  if sqlerrm='Referral rewards enabled without funding' then raise; end if;
  if position('confirmed BDT referral rewards must be funded' in sqlerrm)=0 then raise; end if;
 end;
end $$;
reset role;

-- Service-role processor stays paused and creates no wallet credits by default.
set role service_role;
select set_config('request.jwt.claim.role','service_role',false);
select public.process_eligible_referrals();
reset role;

do $$
begin
 if (select rewards_enabled from public.referral_reward_settings where singleton=true) then
   raise exception 'Referral rewards unexpectedly enabled';
 end if;
 if exists(select 1 from public.wallet_ledger) then
   raise exception 'Referral processor created an unfunded wallet credit';
 end if;
 if (select status from public.referrals where referred_user_id='20000000-0000-4000-8000-000000000003') <> 'registered' then
   raise exception 'Referral should remain registered while rewards are disabled';
 end if;
end $$;

select 'PASS: referral attribution, Member RPC, forced RLS, private grants, default-OFF rewards and no unfunded wallet credits.' as result;
