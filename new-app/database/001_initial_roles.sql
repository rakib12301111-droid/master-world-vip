-- MASTER WORLD VIP fresh role/auth foundation (reviewed v2)
-- Apply ONLY to a newly created MASTER-WORLD-VIP-NEW project after ACTIVE_HEALTHY.
-- Never apply to legacy Production or Staging projects.
-- First OWNER bootstrap is a one-time operator action documented at the end.

create schema if not exists private;
revoke all on schema private from public;
grant usage on schema private to authenticated;

do $$
begin
  create type public.app_role as enum ('owner', 'admin', 'member');
exception when duplicate_object then null;
end $$;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role public.app_role not null default 'member',
  assigned_by uuid references auth.users(id) on delete set null,
  assigned_at timestamptz not null default now()
);

create table if not exists public.role_audit_log (
  id bigint generated always as identity primary key,
  target_user_id uuid not null references auth.users(id) on delete cascade,
  old_role public.app_role,
  new_role public.app_role not null,
  changed_by uuid references auth.users(id) on delete set null,
  changed_at timestamptz not null default now()
);

create index if not exists role_audit_log_target_changed_at_idx
  on public.role_audit_log (target_user_id, changed_at desc);

create or replace function private.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'display_name', ''));

  -- Public sign-up can ONLY create MEMBER.
  insert into public.user_roles (user_id, role)
  values (new.id, 'member');

  return new;
end;
$$;

revoke all on function private.handle_new_user() from public, anon, authenticated;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure private.handle_new_user();

create or replace function private.current_app_role()
returns public.app_role
language sql
stable
security definer
set search_path = ''
as $$
  select ur.role
  from public.user_roles as ur
  where ur.user_id = (select auth.uid())
  limit 1;
$$;

revoke all on function private.current_app_role() from public, anon;
grant execute on function private.current_app_role() to authenticated;

create or replace function private.owner_assign_role(
  target_user_id uuid,
  new_role public.app_role
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  prior_role public.app_role;
  owner_count integer;
begin
  if (select auth.uid()) is null
     or private.current_app_role() is distinct from 'owner' then
    raise exception 'Only OWNER can assign roles';
  end if;

  if target_user_id is null or new_role is null then
    raise exception 'Target user and role are required';
  end if;

  if target_user_id = (select auth.uid()) then
    raise exception 'OWNER cannot change their own role';
  end if;

  -- Serialize role changes to prevent concurrent last-owner removal.
  lock table public.user_roles in exclusive mode;

  select role into prior_role
  from public.user_roles
  where user_id = target_user_id
  for update;

  if not found then
    raise exception 'Target user has no role record';
  end if;

  if prior_role = 'owner' and new_role <> 'owner' then
    select count(*) into owner_count
    from public.user_roles
    where role = 'owner';

    if owner_count <= 1 then
      raise exception 'The last OWNER cannot be demoted';
    end if;
  end if;

  update public.user_roles
  set role = new_role,
      assigned_by = (select auth.uid()),
      assigned_at = now()
  where user_id = target_user_id;

  insert into public.role_audit_log
    (target_user_id, old_role, new_role, changed_by)
  values
    (target_user_id, prior_role, new_role, (select auth.uid()));
end;
$$;

revoke all on function private.owner_assign_role(uuid, public.app_role) from public, anon;
grant execute on function private.owner_assign_role(uuid, public.app_role) to authenticated;

create or replace function private.set_profile_updated_at()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

revoke all on function private.set_profile_updated_at() from public, anon, authenticated;

drop trigger if exists profiles_set_updated_at on public.profiles;
create trigger profiles_set_updated_at
  before update on public.profiles
  for each row execute procedure private.set_profile_updated_at();

alter table public.profiles enable row level security;
alter table public.user_roles enable row level security;
alter table public.role_audit_log enable row level security;

drop policy if exists profiles_select_self on public.profiles;
create policy profiles_select_self
  on public.profiles for select
  to authenticated
  using (id = (select auth.uid()));

drop policy if exists profiles_update_self on public.profiles;
create policy profiles_update_self
  on public.profiles for update
  to authenticated
  using (id = (select auth.uid()))
  with check (id = (select auth.uid()));

drop policy if exists user_roles_select_self_or_owner on public.user_roles;
create policy user_roles_select_self_or_owner
  on public.user_roles for select
  to authenticated
  using (user_id = (select auth.uid()) or private.current_app_role() = 'owner');

drop policy if exists role_audit_owner_read on public.role_audit_log;
create policy role_audit_owner_read
  on public.role_audit_log for select
  to authenticated
  using (private.current_app_role() = 'owner');

revoke all on public.role_audit_log from anon, authenticated;
grant select on public.role_audit_log to authenticated;

revoke all on public.user_roles from anon, authenticated;
grant select on public.user_roles to authenticated;

revoke all on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;
grant update (display_name) on public.profiles to authenticated;

-- No client-side INSERT/UPDATE/DELETE on user_roles.
-- No client-side INSERT/DELETE on profiles or role_audit_log.
-- RLS remains enabled on every exposed table.

-- ONE-TIME OWNER bootstrap (run manually as database owner only AFTER the
-- first OWNER Auth user is created privately and its UUID is verified):
-- INSERT INTO public.user_roles (user_id, role)
-- VALUES ('<VERIFIED_FIRST_OWNER_AUTH_UUID>', 'owner');
-- Never expose this operation through public signup, browser code, or an API.
