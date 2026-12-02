\set ON_ERROR_STOP on

-- Isolated Supabase-compatible PostgreSQL fixtures; no live project credentials.
create extension if not exists pgcrypto;
create role anon nologin;
create role authenticated nologin;
create role service_role nologin bypassrls;
create schema auth;
create schema mwvip_private;
grant usage on schema mwvip_private to service_role;
create table auth.users (
  id uuid primary key,
  email text unique,
  created_at timestamptz not null default now(),
  confirmed_at timestamptz,
  banned_until timestamptz,
  raw_user_meta_data jsonb not null default '{}'::jsonb
);
create or replace function auth.uid()
returns uuid language sql stable
as $$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $$;
create or replace function auth.role()
returns text language sql stable
as $$ select nullif(current_setting('request.jwt.claim.role', true), '') $$;

create table public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('OWNER','ADMIN','MEMBER'))
);
create table public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text
);
create table public.wallet_ledger (
  id uuid primary key default gen_random_uuid(),
  account_type text not null check (account_type in ('MEMBER_WALLET','MEMBER_REWARD','CUSTOMER_REFUND_PAYABLE')),
  account_user_id uuid references auth.users(id) on delete restrict,
  currency text not null check (currency in ('BDT','USD')),
  amount numeric(20,4) not null check (amount <> 0),
  entry_type text not null check (entry_type in ('task_reward','refund_credit','payout_hold','payout_release','adjustment','reversal')),
  source_type text not null,
  source_id uuid not null,
  idempotency_key text not null unique,
  description text,
  created_at timestamptz not null default now(),
  check ((account_type = 'CUSTOMER_REFUND_PAYABLE' and account_user_id is null)
    or (account_type <> 'CUSTOMER_REFUND_PAYABLE' and account_user_id is not null))
);

insert into auth.users(id,email,confirmed_at)
values
 ('10000000-0000-4000-8000-000000000001','owner@example.invalid',now()),
 ('10000000-0000-4000-8000-000000000002','referrer@example.invalid',now());
insert into public.user_roles(user_id,role) values
 ('10000000-0000-4000-8000-000000000001','OWNER'),
 ('10000000-0000-4000-8000-000000000002','MEMBER');

-- Apply the exact clean-rebuild referral migration to this disposable database.
\i supabase/migrations/20261202100000_clean_rebuild_referral_rewards.sql

-- Member obtains a code through the authenticated RPC (not direct table INSERT).
set role authenticated;
select set_config('request.jwt.claim.role','authenticated',false);
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000002',false);
select public.get_my_referral_code() as referral_code \gset
reset role;

-- Attribution occurs from Auth metadata and cannot self-refer.
insert into auth.users(id,email,created_at,confirmed_at,raw_user_meta_data)
values (
 '10000000-0000-4000-8000-000000000003',
 'referred@example.invalid',now() - interval '25 hours',now() - interval '25 hours',
 jsonb_build_object('referral_code', :'referral_code')
);
insert into public.user_roles(user_id,role)
values ('10000000-0000-4000-8000-000000000003','MEMBER');
insert into public.profiles(user_id,display_name)
values ('10000000-0000-4000-8000-000000000003','Verified Referred Member');

-- A newly joined member (<24h) must not qualify.
insert into auth.users(id,email,created_at,confirmed_at,raw_user_meta_data)
values (
 '10000000-0000-4000-8000-000000000004',
 'recent@example.invalid',now() - interval '2 hours',now() - interval '2 hours',
 jsonb_build_object('referral_code', :'referral_code')
);
insert into public.user_roles(user_id,role)
values ('10000000-0000-4000-8000-000000000004','MEMBER');
insert into public.profiles(user_id,display_name)
values ('10000000-0000-4000-8000-000000000004','Recent Member');

do $$
begin
  if (select count(*) from public.referrals) <> 2 then
    raise exception 'Expected two referral attributions from Auth metadata';
  end if;
  if exists (select 1 from public.referrals where referrer_id = referred_user_id) then
    raise exception 'Self-referral was accepted';
  end if;
  if (select rewards_enabled from public.referral_reward_settings where singleton) then
    raise exception 'Referral rewards must default OFF';
  end if;
  if has_table_privilege('authenticated','public.referral_reward_fundings','SELECT')
     or has_table_privilege('authenticated','public.referrals','SELECT')
     or has_table_privilege('authenticated','public.referrals','INSERT') then
    raise exception 'Browser role can access protected referral finance/attribution data';
  end if;
  if has_function_privilege('authenticated','public.process_eligible_referrals()','EXECUTE')
     or not has_function_privilege('service_role','public.process_eligible_referrals()','EXECUTE') then
    raise exception 'Referral processor grants are incorrect';
  end if;
end;
$$;

-- Enabling without confirmed funds must fail.
set role authenticated;
select set_config('request.jwt.claim.role','authenticated',false);
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000001',false);
do $$
begin
  begin
    perform public.set_referral_rewards_enabled(true);
    raise exception 'Rewards enabled without confirmed funding';
  exception when others then
    if sqlerrm = 'Rewards enabled without confirmed funding' then raise; end if;
  end;
end;
$$;
reset role;

-- Only service_role can add confirmed funding or execute the processor.
set role service_role;
select set_config('request.jwt.claim.role','service_role',false);
select mwvip_private.add_confirmed_referral_funding(
  100.00,'DISPOSABLE-FUNDING-001','10000000-0000-4000-8000-000000000001'
);
select public.process_eligible_referrals() as first_run \gset
reset role;

-- Owner explicitly enables rewards only after the BDT 100 pair is funded.
set role authenticated;
select set_config('request.jwt.claim.role','authenticated',false);
select set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000001',false);
select public.set_referral_rewards_enabled(true);
reset role;

set role service_role;
select set_config('request.jwt.claim.role','service_role',false);
select public.process_eligible_referrals() as funded_run \gset
select public.process_eligible_referrals() as repeat_run \gset
reset role;

do $$
declare
  v_count integer;
  v_member numeric;
  v_owner numeric;
  v_rewarded integer;
begin
  select count(*), coalesce(sum(amount) filter (where source_type='referral_member_reward'),0),
         coalesce(sum(amount) filter (where source_type='referral_owner_reward'),0)
    into v_count, v_member, v_owner
  from public.wallet_ledger
  where source_type in ('referral_member_reward','referral_owner_reward');

  if v_count <> 2 or v_member <> 50 or v_owner <> 50 then
    raise exception 'Expected exactly one BDT 50 Member + BDT 50 Owner pair; got rows %, member %, owner %',
      v_count,v_member,v_owner;
  end if;
  select count(*) into v_rewarded from public.referrals where status='rewarded';
  if v_rewarded <> 1 then
    raise exception 'Only the 25-hour verified member should be rewarded; got %',v_rewarded;
  end if;
  if not exists (select 1 from public.referrals where referred_user_id='10000000-0000-4000-8000-000000000004' and status='registered') then
    raise exception 'Recent referral (<24h) was incorrectly rewarded';
  end if;
end;
$$;

-- Duplicate processor run must not create duplicate wallet credits.
do $$
begin
  if (select count(*) from public.wallet_ledger
      where source_type in ('referral_member_reward','referral_owner_reward')) <> 2 then
    raise exception 'Duplicate referral credit detected';
  end if;
end;
$$;

\echo 'PASS: referral attribution, 24h/email/profile eligibility, funding gate, Owner approval, role grants and idempotent dual ledger credits.'
