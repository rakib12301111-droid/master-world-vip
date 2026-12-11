-- MASTER WORLD VIP: Owner-controlled ADMIN permission scopes
-- Target: arjgfuerunsxkonfkord only. This migration contains no Wallet, Payment, or Referral objects.
-- ADMIN receives no permissions by default. OWNER must explicitly grant each allowlisted scope.
-- Owner approval recorded: APPLY-MASTER-WORLD-VIP-MIGRATIONS (this file only).
-- Browser roles cannot directly read or mutate the scope ledger.

create table if not exists public.admin_permission_scopes (
  admin_user_id uuid not null references auth.users(id) on delete cascade,
  scope_code text not null check (scope_code in (
    'work.read',
    'work.queue.manage',
    'ads.read',
    'ads.campaigns.manage',
    'orders.read',
    'orders.review',
    'subscriptions.read',
    'wallet.read',
    'integrations.read',
    'international_income.read'
  )),
  granted_by uuid not null references auth.users(id) on delete restrict,
  created_at timestamptz not null default now(),
  primary key (admin_user_id, scope_code)
);

alter table public.admin_permission_scopes enable row level security;
alter table public.admin_permission_scopes force row level security;
revoke all on public.admin_permission_scopes from public, anon, authenticated;
grant all on public.admin_permission_scopes to service_role;

create or replace function public.owner_manage_admin_permission_scope(
  p_admin_user_id uuid,
  p_scope_code text,
  p_enabled boolean
)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare target_role text;
begin
  if auth.uid() is null then
    raise exception 'A verified OWNER session is required';
  end if;

  if not exists (
    select 1 from public.user_roles
    where user_id = auth.uid() and role = 'OWNER'
  ) then
    raise exception 'Only OWNER can manage ADMIN permission scopes';
  end if;

  if p_admin_user_id is null or p_scope_code is null or p_enabled is null then
    raise exception 'Admin UUID, scope and enabled state are required';
  end if;

  if p_scope_code not in (
    'work.read','work.queue.manage','ads.read','ads.campaigns.manage',
    'orders.read','orders.review','subscriptions.read','wallet.read',
    'integrations.read','international_income.read'
  ) then
    raise exception 'Scope is not in the approved ADMIN allowlist';
  end if;

  select role into target_role
  from public.user_roles where user_id = p_admin_user_id;

  if target_role is distinct from 'ADMIN' then
    raise exception 'Permission scopes can only be assigned to an existing ADMIN';
  end if;

  if p_enabled then
    insert into public.admin_permission_scopes(admin_user_id, scope_code, granted_by)
    values (p_admin_user_id, p_scope_code, auth.uid())
    on conflict (admin_user_id, scope_code) do update
      set granted_by = excluded.granted_by, created_at = now();
  else
    delete from public.admin_permission_scopes
    where admin_user_id = p_admin_user_id and scope_code = p_scope_code;
  end if;

  return p_enabled;
end;
$$;

create or replace function public.owner_list_admin_permission_scopes()
returns table (
  admin_user_id uuid,
  scope_code text,
  granted_by uuid,
  created_at timestamptz
)
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null or not exists (
    select 1 from public.user_roles
    where user_id = auth.uid() and role = 'OWNER'
  ) then
    raise exception 'Only a verified OWNER can list ADMIN permission scopes';
  end if;

  return query
  select s.admin_user_id, s.scope_code, s.granted_by, s.created_at
  from public.admin_permission_scopes s
  order by s.admin_user_id, s.scope_code;
end;
$$;

create or replace function public.current_admin_permission_scopes()
returns text[]
language sql
stable
security definer
set search_path = ''
as $$
  select case
    when auth.uid() is null then array[]::text[]
    when exists (
      select 1 from public.user_roles
      where user_id = auth.uid() and role = 'OWNER'
    ) then array['*']::text[]
    when exists (
      select 1 from public.user_roles
      where user_id = auth.uid() and role = 'ADMIN'
    ) then coalesce((
      select array_agg(s.scope_code order by s.scope_code)
      from public.admin_permission_scopes s
      where s.admin_user_id = auth.uid()
    ), array[]::text[])
    else array[]::text[]
  end;
$$;

revoke all on function public.owner_manage_admin_permission_scope(uuid, text, boolean) from public, anon, authenticated;
revoke all on function public.owner_list_admin_permission_scopes() from public, anon, authenticated;
revoke all on function public.current_admin_permission_scopes() from public, anon, authenticated;
grant execute on function public.owner_manage_admin_permission_scope(uuid, text, boolean) to authenticated;
grant execute on function public.owner_list_admin_permission_scopes() to authenticated;
grant execute on function public.current_admin_permission_scopes() to authenticated;

comment on table public.admin_permission_scopes is
  'Owner-managed allowlist of ADMIN scopes. No default grants; browser table access is revoked.';
