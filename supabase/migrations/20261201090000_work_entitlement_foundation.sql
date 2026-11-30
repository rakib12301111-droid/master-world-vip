-- MASTER WORLD VIP: server-owned Automatic Work entitlement foundation
-- SOURCE ONLY. Must be reviewed and applied ONLY to disposable PostgreSQL until production gates pass.
-- Target project: arjgfuerunsxkonfkord. Never use legacy project lztbbrzeuyjkuiyzrsxp.
-- No user, quota, price, payment provider, or free-admin UUID is seeded by this migration.

create table if not exists public.owner_work_config (
  singleton boolean primary key default true check (singleton),
  designated_free_admin_id uuid references auth.users(id) on delete restrict,
  free_admin_quota bigint not null default 0 check (free_admin_quota >= 0),
  updated_by uuid references auth.users(id) on delete set null,
  updated_at timestamptz not null default now()
);

insert into public.owner_work_config (singleton)
values (true)
on conflict (singleton) do nothing;

create table if not exists public.work_entitlements (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  plan_code text not null check (plan_code in ('ADMIN_FREE', 'PAID')),
  status text not null check (status in ('active','expired','suspended','cancelled','refunded','revoked')),
  starts_at timestamptz not null default now(),
  ends_at timestamptz,
  quota_limit bigint not null check (quota_limit >= 0),
  quota_used bigint not null default 0 check (quota_used >= 0 and quota_used <= quota_limit),
  payment_reference text unique,
  payment_verified_at timestamptz,
  granted_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint paid_entitlement_requires_verified_payment check (
    plan_code <> 'PAID' or
    (payment_reference is not null and length(btrim(payment_reference)) > 0 and payment_verified_at is not null)
  ),
  constraint admin_free_has_no_payment_reference check (
    plan_code <> 'ADMIN_FREE' or
    (payment_reference is null and payment_verified_at is null)
  ),
  constraint entitlement_end_after_start check (ends_at is null or ends_at > starts_at)
);

create unique index if not exists work_entitlements_one_active_free_admin
on public.work_entitlements (plan_code)
where plan_code = 'ADMIN_FREE' and status = 'active';

create index if not exists work_entitlements_user_status_idx
on public.work_entitlements (user_id, status, starts_at, ends_at);

alter table public.owner_work_config enable row level security;
alter table public.owner_work_config force row level security;
alter table public.work_entitlements enable row level security;
alter table public.work_entitlements force row level security;
revoke all on public.owner_work_config, public.work_entitlements from public, anon, authenticated;
grant all on public.owner_work_config, public.work_entitlements to service_role;

create or replace function public.enforce_work_entitlement_policy()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  configured_admin uuid;
  assigned_role text;
begin
  select c.designated_free_admin_id into configured_admin
  from public.owner_work_config c where c.singleton = true;

  select r.role into assigned_role
  from public.user_roles r where r.user_id = new.user_id;

  if assigned_role is null or assigned_role not in ('OWNER','ADMIN','MEMBER') then
    raise exception 'A verified application role is required';
  end if;

  if new.plan_code = 'ADMIN_FREE' then
    if assigned_role <> 'ADMIN' or configured_admin is null or new.user_id <> configured_admin then
      raise exception 'ADMIN_FREE is restricted to the single owner-designated ADMIN UUID';
    end if;
    if new.quota_limit = 0 then
      raise exception 'Free Admin quota must be configured above zero';
    end if;
  elsif new.plan_code = 'PAID' then
    if new.payment_reference is null or new.payment_verified_at is null then
      raise exception 'Paid entitlement requires verified settled payment metadata';
    end if;
  end if;

  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists work_entitlement_policy_guard on public.work_entitlements;
create trigger work_entitlement_policy_guard
before insert or update on public.work_entitlements
for each row execute function public.enforce_work_entitlement_policy();

create or replace function public.set_designated_free_admin(
  p_user_id uuid,
  p_quota_limit bigint,
  p_actor_user_id uuid
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare target_role text;
begin
  -- This owner-control RPC is callable only by an authenticated OWNER.
  -- The supplied actor UUID must match the verified JWT subject; never trust a caller-provided identity alone.
  if auth.uid() is null or p_actor_user_id is distinct from auth.uid() then
    raise exception 'A verified OWNER session is required';
  end if;
  if not exists (select 1 from public.user_roles where user_id = auth.uid() and role = 'OWNER') then
    raise exception 'Only an OWNER can configure the designated Free Admin';
  end if;
  if p_user_id is null or p_quota_limit is null or p_quota_limit <= 0 then
    raise exception 'A valid Admin UUID and positive quota are required';
  end if;
  select role into target_role from public.user_roles where user_id = p_user_id;
  if target_role is distinct from 'ADMIN' then
    raise exception 'Only an existing ADMIN can receive the designated Free Plan';
  end if;

  update public.work_entitlements
  set status = 'revoked', updated_at = now()
  where plan_code = 'ADMIN_FREE' and status = 'active' and user_id <> p_user_id;

  insert into public.owner_work_config(singleton, designated_free_admin_id, free_admin_quota, updated_by, updated_at)
  values (true, p_user_id, p_quota_limit, p_actor_user_id, now())
  on conflict (singleton) do update
    set designated_free_admin_id = excluded.designated_free_admin_id,
        free_admin_quota = excluded.free_admin_quota,
        updated_by = excluded.updated_by,
        updated_at = now();

  insert into public.work_entitlements(user_id, plan_code, status, quota_limit, granted_by)
  values (p_user_id, 'ADMIN_FREE', 'active', p_quota_limit, p_actor_user_id)
  on conflict (plan_code) where plan_code = 'ADMIN_FREE' and status = 'active'
  do update set quota_limit = excluded.quota_limit, quota_used = 0,
                starts_at = now(), ends_at = null, updated_at = now();
end;
$$;

create or replace function public.grant_verified_paid_work_entitlement(
  p_user_id uuid,
  p_quota_limit bigint,
  p_starts_at timestamptz,
  p_ends_at timestamptz,
  p_payment_reference text,
  p_payment_verified_at timestamptz,
  p_granted_by uuid
)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare entitlement_id uuid;
begin
  if p_user_id is null or p_quota_limit is null or p_quota_limit <= 0
     or p_payment_reference is null or length(btrim(p_payment_reference)) = 0
     or p_payment_verified_at is null or p_starts_at is null
     or (p_ends_at is not null and p_ends_at <= p_starts_at) then
    raise exception 'Incomplete or invalid verified Paid Plan grant';
  end if;
  if not exists (select 1 from public.user_roles where user_id = p_user_id and role in ('OWNER','ADMIN','MEMBER')) then
    raise exception 'A verified application role is required';
  end if;

  insert into public.work_entitlements(
    user_id, plan_code, status, starts_at, ends_at, quota_limit,
    payment_reference, payment_verified_at, granted_by
  ) values (
    p_user_id, 'PAID', 'active', p_starts_at, p_ends_at, p_quota_limit,
    p_payment_reference, p_payment_verified_at, p_granted_by
  ) returning id into entitlement_id;

  return entitlement_id;
end;
$$;

revoke all on function public.enforce_work_entitlement_policy() from public, anon, authenticated;
revoke all on function public.set_designated_free_admin(uuid, bigint, uuid) from public, anon, authenticated;
revoke all on function public.grant_verified_paid_work_entitlement(uuid, bigint, timestamptz, timestamptz, text, timestamptz, uuid) from public, anon, authenticated;
grant execute on function public.set_designated_free_admin(uuid, bigint, uuid) to authenticated;
grant execute on function public.grant_verified_paid_work_entitlement(uuid, bigint, timestamptz, timestamptz, text, timestamptz, uuid) to service_role;

comment on table public.work_entitlements is 'Server-only entitlement ledger. No browser role can read or mutate plan access.';
comment on table public.owner_work_config is 'Server-only singleton owner configuration. Empty until designated Admin UUID and quota are explicitly configured.';
