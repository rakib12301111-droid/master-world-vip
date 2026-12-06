-- MASTER WORLD VIP: referral attribution and tracking only.
-- NO referral bonus, funding, reward processor, or wallet credits.
-- Apply to isolated disposable PostgreSQL first. This is a historical pending migration
-- that is intentionally tested after remote-applied 20261204073000 on the preview branch.

create schema if not exists mwvip_private;
revoke all on schema mwvip_private from public, anon, authenticated;
grant usage on schema mwvip_private to service_role;

create table if not exists public.member_referral_codes (
  id uuid primary key default gen_random_uuid(),
  member_user_id uuid not null unique references auth.users(id) on delete cascade,
  referral_code text not null unique
    check (referral_code ~ '^[A-F0-9]{10}$'),
  created_at timestamptz not null default now()
);

create table if not exists public.referrals (
  id uuid primary key default gen_random_uuid(),
  referrer_id uuid not null references auth.users(id) on delete restrict,
  referred_user_id uuid not null unique references auth.users(id) on delete cascade,
  referral_code_id uuid not null references public.member_referral_codes(id) on delete restrict,
  attributed_at timestamptz not null default now()
);

create index if not exists referrals_referrer_attributed_idx
  on public.referrals(referrer_id, attributed_at desc);

alter table public.member_referral_codes enable row level security;
alter table public.member_referral_codes force row level security;
alter table public.referrals enable row level security;
alter table public.referrals force row level security;

revoke all on public.member_referral_codes from public, anon, authenticated;
revoke all on public.referrals from public, anon, authenticated;
grant select on public.member_referral_codes to authenticated;
grant select on public.referrals to authenticated;
grant all on public.member_referral_codes to service_role;
grant all on public.referrals to service_role;

drop policy if exists member_reads_own_referral_code on public.member_referral_codes;
create policy member_reads_own_referral_code
  on public.member_referral_codes
  for select to authenticated
  using (member_user_id = (select auth.uid()));

drop policy if exists member_reads_own_referral_attributions on public.referrals;
create policy member_reads_own_referral_attributions
  on public.referrals
  for select to authenticated
  using (referrer_id = (select auth.uid()));

-- The code-generation RPC is the only client-facing write path, and it only
-- creates/retrieves a code for the caller's own MEMBER account.
create or replace function public.get_my_referral_code()
returns text
language plpgsql
security definer
set search_path = ''
as $function$
declare
  caller_id uuid;
  result_code text;
begin
  caller_id := auth.uid();
  if caller_id is null then
    raise exception 'A signed-in MEMBER session is required';
  end if;

  if not exists (
    select 1 from public.user_roles
    where user_id = caller_id and role = 'MEMBER'
  ) then
    raise exception 'Only MEMBER accounts can use referral tracking';
  end if;

  insert into public.member_referral_codes(member_user_id, referral_code)
  values (
    caller_id,
    upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 10))
  )
  on conflict (member_user_id) do nothing;

  select referral_code into result_code
  from public.member_referral_codes
  where member_user_id = caller_id;

  return result_code;
end;
$function$;

revoke all on function public.get_my_referral_code() from public, anon, authenticated;
grant execute on function public.get_my_referral_code() to authenticated;

-- Attribution is metadata-only. It records the referrer but never creates
-- a reward, funding record, wallet entry, entitlement, or financial balance.
create or replace function mwvip_private.attribute_new_referral()
returns trigger
language plpgsql
security definer
set search_path = ''
as $function$
declare
  matched_code public.member_referral_codes%rowtype;
begin
  if new.raw_user_meta_data is null
     or jsonb_typeof(new.raw_user_meta_data) <> 'object' then
    return new;
  end if;

  if nullif(btrim(new.raw_user_meta_data ->> 'referral_code'), '') is null then
    return new;
  end if;

  select c.*
    into matched_code
    from public.member_referral_codes c
    join public.user_roles r on r.user_id = c.member_user_id
   where upper(c.referral_code) = upper(btrim(new.raw_user_meta_data ->> 'referral_code'))
     and r.role = 'MEMBER'
   limit 1;

  if matched_code.id is null or matched_code.member_user_id = new.id then
    return new;
  end if;

  insert into public.referrals(referrer_id, referred_user_id, referral_code_id)
  values (matched_code.member_user_id, new.id, matched_code.id)
  on conflict (referred_user_id) do nothing;

  return new;
end;
$function$;

revoke all on function mwvip_private.attribute_new_referral() from public, anon, authenticated;

drop trigger if exists auth_user_referral_attribution on auth.users;
create trigger auth_user_referral_attribution
  after insert on auth.users
  for each row execute function mwvip_private.attribute_new_referral();

comment on table public.member_referral_codes is
  'Referral tracking codes for MEMBER accounts only. No financial rewards are attached.';
comment on table public.referrals is
  'Non-financial referral attribution records. This table never credits wallets or balances.';
