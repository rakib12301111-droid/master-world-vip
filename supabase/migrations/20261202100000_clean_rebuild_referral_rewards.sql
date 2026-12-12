-- MASTER WORLD VIP — clean-rebuild referral rewards (BDT-only first release)
-- Target: arjgfuerunsxkonfkord / clean-rebuild-master-world-vip only.
-- Rewards default OFF. Both Member and Owner rewards require confirmed funding.
-- No production migration is performed by this file or its CI workflow.

-- The private schema is required by the trigger function below. Create it here
-- so a clean local reset does not depend on a later historical migration.
create schema if not exists mwvip_private;
revoke all on schema mwvip_private from public, anon, authenticated;
grant usage on schema mwvip_private to service_role;

create table if not exists public.member_referral_codes (
  user_id uuid primary key references auth.users(id) on delete cascade,
  code text not null unique check (code ~ '^MW[0-9A-F]{10}$'),
  created_at timestamptz not null default now()
);

create table if not exists public.referrals (
  id uuid primary key default gen_random_uuid(),
  referrer_id uuid not null references auth.users(id) on delete restrict,
  referred_user_id uuid not null unique references auth.users(id) on delete restrict,
  referral_code text not null,
  status text not null default 'registered'
    check (status in ('registered','qualified','rewarded','rejected')),
  created_at timestamptz not null default now(),
  qualified_at timestamptz,
  rewarded_at timestamptz,
  check (referrer_id <> referred_user_id)
);

create index if not exists referrals_reward_queue_idx
  on public.referrals(status, created_at);

create table if not exists public.referral_reward_settings (
  singleton boolean primary key default true check (singleton),
  reward_amount_bdt numeric(12,2) not null default 50.00 check (reward_amount_bdt > 0),
  rewards_enabled boolean not null default false,
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);

insert into public.referral_reward_settings(singleton)
values (true)
on conflict (singleton) do nothing;

create table if not exists public.referral_reward_fundings (
  id uuid primary key default gen_random_uuid(),
  amount_bdt numeric(12,2) not null check (amount_bdt > 0),
  funding_reference text not null unique check (length(btrim(funding_reference)) between 4 and 160),
  confirmed_funds boolean not null default true check (confirmed_funds),
  confirmed_by uuid references auth.users(id) on delete set null,
  confirmed_at timestamptz not null default now(),
  created_at timestamptz not null default now()
);

alter table public.member_referral_codes enable row level security;
alter table public.member_referral_codes force row level security;
alter table public.referrals enable row level security;
alter table public.referrals force row level security;
alter table public.referral_reward_settings enable row level security;
alter table public.referral_reward_settings force row level security;
alter table public.referral_reward_fundings enable row level security;
alter table public.referral_reward_fundings force row level security;

revoke all on public.member_referral_codes, public.referrals,
  public.referral_reward_settings, public.referral_reward_fundings
from public, anon, authenticated;
grant select on public.member_referral_codes to authenticated;
grant all on public.member_referral_codes, public.referrals,
  public.referral_reward_settings, public.referral_reward_fundings to service_role;

drop policy if exists member_reads_own_referral_code on public.member_referral_codes;
create policy member_reads_own_referral_code
on public.member_referral_codes for select to authenticated
using (user_id = (select auth.uid()));

create or replace function public.get_my_referral_code()
returns text
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_user uuid := auth.uid();
  v_code text;
begin
  if v_user is null then raise exception 'Authentication required'; end if;
  if not exists (
    select 1 from public.user_roles r
    where r.user_id = v_user and r.role = 'MEMBER'
  ) then
    raise exception 'Only a mapped MEMBER can create a referral code';
  end if;

  insert into public.member_referral_codes(user_id, code)
  values (v_user, 'MW' || upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 10)))
  on conflict (user_id) do nothing;

  select c.code into v_code
  from public.member_referral_codes c where c.user_id = v_user;
  return v_code;
end;
$function$;

revoke all on function public.get_my_referral_code() from public, anon;
grant execute on function public.get_my_referral_code() to authenticated;

create or replace function mwvip_private.attribute_new_referral()
returns trigger
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_code text;
  v_referrer uuid;
begin
  v_code := upper(btrim(coalesce(new.raw_user_meta_data ->> 'referral_code', '')));
  if v_code = '' then return new; end if;

  select c.user_id into v_referrer
  from public.member_referral_codes c
  join public.user_roles r on r.user_id = c.user_id and r.role = 'MEMBER'
  where c.code = v_code;

  if v_referrer is null or v_referrer = new.id then return new; end if;

  insert into public.referrals(referrer_id, referred_user_id, referral_code)
  values (v_referrer, new.id, v_code)
  on conflict (referred_user_id) do nothing;

  return new;
end;
$function$;

revoke all on function mwvip_private.attribute_new_referral() from public, anon, authenticated;
grant execute on function mwvip_private.attribute_new_referral() to service_role;

drop trigger if exists mwvip_attribute_new_referral on auth.users;
create trigger mwvip_attribute_new_referral
after insert on auth.users
for each row execute function mwvip_private.attribute_new_referral();

create or replace function public.set_referral_rewards_enabled(p_enabled boolean)
returns boolean
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_actor uuid := auth.uid();
  v_reward numeric(12,2);
  v_budget numeric(12,2);
begin
  if v_actor is null or not exists (
    select 1 from public.user_roles r where r.user_id = v_actor and r.role = 'OWNER'
  ) then
    raise exception 'A verified OWNER session is required';
  end if;

  select s.reward_amount_bdt into v_reward
  from public.referral_reward_settings s where s.singleton = true;

  select
    coalesce((select sum(f.amount_bdt) from public.referral_reward_fundings f where f.confirmed_funds),0)
    - coalesce((select sum(w.amount) from public.wallet_ledger w
      where w.source_type in ('referral_member_reward','referral_owner_reward')),0)
  into v_budget;

  if p_enabled and v_budget < (v_reward * 2) then
    raise exception 'At least two confirmed BDT referral rewards must be funded before enabling';
  end if;

  update public.referral_reward_settings
  set rewards_enabled = p_enabled, updated_by = v_actor, updated_at = now()
  where singleton = true;

  return true;
end;
$function$;

revoke all on function public.set_referral_rewards_enabled(boolean) from public, anon;
grant execute on function public.set_referral_rewards_enabled(boolean) to authenticated;

create or replace function mwvip_private.add_confirmed_referral_funding(
  p_amount_bdt numeric,
  p_funding_reference text,
  p_confirmed_by uuid
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_id uuid;
begin
  if coalesce(auth.role(),'') <> 'service_role' then
    raise exception 'Service role required';
  end if;
  if p_amount_bdt is null or p_amount_bdt <= 0
     or p_funding_reference is null
     or length(btrim(p_funding_reference)) not between 4 and 160 then
    raise exception 'Valid confirmed funding evidence is required';
  end if;

  insert into public.referral_reward_fundings(
    amount_bdt, funding_reference, confirmed_funds, confirmed_by
  ) values (
    p_amount_bdt, btrim(p_funding_reference), true, p_confirmed_by
  )
  returning id into v_id;

  return v_id;
end;
$function$;

revoke all on function mwvip_private.add_confirmed_referral_funding(numeric,text,uuid) from public, anon, authenticated;
grant execute on function mwvip_private.add_confirmed_referral_funding(numeric,text,uuid) to service_role;

create or replace function public.process_eligible_referrals()
returns jsonb
language plpgsql
security definer
set search_path = ''
as $function$
declare
  v_row record;
  v_owner uuid;
  v_owner_count integer;
  v_reward numeric(12,2);
  v_budget numeric(12,2);
  v_qualified integer := 0;
  v_credited integer := 0;
begin
  if coalesce(auth.role(),'') <> 'service_role' then
    raise exception 'Service role required';
  end if;

  perform pg_advisory_xact_lock(hashtextextended('mwvip-clean-referral-processor',0));

  if not exists (
    select 1 from public.referral_reward_settings
    where singleton = true and rewards_enabled = true
  ) then
    return jsonb_build_object('qualified',0,'credited_referrals',0,'paused',true);
  end if;

  select count(*), (array_agg(user_id order by user_id))[1]
    into v_owner_count, v_owner
  from public.user_roles where role = 'OWNER';
  if v_owner_count <> 1 then
    return jsonb_build_object(
      'qualified',0,'credited_referrals',0,'paused',true,
      'reason','exactly_one_owner_role_required','owner_count',v_owner_count
    );
  end if;

  select reward_amount_bdt into v_reward
  from public.referral_reward_settings where singleton = true;

  for v_row in
    select r.id, r.referrer_id, r.referred_user_id, r.status
    from public.referrals r
    join auth.users u on u.id = r.referred_user_id
    join public.profiles p on p.user_id = u.id
    join public.user_roles referred_role on referred_role.user_id = u.id and referred_role.role = 'MEMBER'
    where r.status in ('registered','qualified')
      and u.created_at <= now() - interval '24 hours'
      and u.confirmed_at is not null
      and (u.banned_until is null or u.banned_until <= now())
      and length(btrim(coalesce(p.display_name,''))) > 0
      and r.referrer_id <> u.id
    order by r.created_at, r.id
    for update of r skip locked
  loop
    if v_row.status = 'registered' then
      update public.referrals
      set status = 'qualified', qualified_at = coalesce(qualified_at, now())
      where id = v_row.id and status = 'registered';
      v_qualified := v_qualified + 1;
    end if;

    select
      coalesce((select sum(f.amount_bdt) from public.referral_reward_fundings f where f.confirmed_funds),0)
      - coalesce((select sum(w.amount) from public.wallet_ledger w
        where w.source_type in ('referral_member_reward','referral_owner_reward')),0)
    into v_budget;

    if v_budget < (v_reward * 2) then
      exit;
    end if;

    if exists (
      select 1 from public.wallet_ledger w
      where w.idempotency_key in (
        'referral:' || v_row.id::text || ':member',
        'referral:' || v_row.id::text || ':owner'
      )
    ) then
      if (select count(*) from public.wallet_ledger w
          where w.idempotency_key in (
            'referral:' || v_row.id::text || ':member',
            'referral:' || v_row.id::text || ':owner'
          )) <> 2 then
        raise exception 'Partial referral reward ledger detected for referral %', v_row.id;
      end if;
      update public.referrals set status = 'rewarded', rewarded_at = coalesce(rewarded_at,now())
      where id = v_row.id;
      continue;
    end if;

    insert into public.wallet_ledger(
      account_type, account_user_id, currency, amount, entry_type,
      source_type, source_id, idempotency_key, description
    ) values
      ('MEMBER_REWARD', v_row.referrer_id, 'BDT', v_reward, 'task_reward',
       'referral_member_reward', v_row.id, 'referral:' || v_row.id::text || ':member',
       'Verified direct member referral reward'),
      ('MEMBER_REWARD', v_owner, 'BDT', v_reward, 'task_reward',
       'referral_owner_reward', v_row.id, 'referral:' || v_row.id::text || ':owner',
       'Additional Owner network referral reward');

    update public.referrals
    set status = 'rewarded', rewarded_at = now()
    where id = v_row.id;

    v_credited := v_credited + 1;
  end loop;

  return jsonb_build_object(
    'qualified',v_qualified,
    'credited_referrals',v_credited,
    'member_reward_bdt',v_reward,
    'owner_reward_bdt',v_reward,
    'paused',false
  );
end;
$function$;

revoke all on function public.process_eligible_referrals() from public, anon, authenticated;
grant execute on function public.process_eligible_referrals() to service_role;

comment on table public.referrals is
  'Clean-rebuild referral attribution. Rewards require email confirmation, 24-hour good standing, completed profile and confirmed reward funding.';
comment on function public.process_eligible_referrals() is
  'Service-role-only, serialized and idempotent BDT referral processor. Credits Member and single Owner only from confirmed reward funding; rewards default disabled.';
