-- MASTER WORLD VIP fresh role/auth foundation
-- Apply ONLY to the new MASTER-WORLD-VIP-NEW project after it is ACTIVE_HEALTHY.
-- Do not apply to either retired/legacy project.

create type public.app_role as enum ('owner', 'admin', 'member');

create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role public.app_role not null default 'member',
  assigned_by uuid references auth.users(id) on delete set null,
  assigned_at timestamptz not null default now()
);

create table public.role_audit_log (
  id bigint generated always as identity primary key,
  target_user_id uuid not null references auth.users(id) on delete cascade,
  old_role public.app_role,
  new_role public.app_role not null,
  changed_by uuid references auth.users(id) on delete set null,
  changed_at timestamptz not null default now()
);

create index role_audit_log_target_changed_at_idx
  on public.role_audit_log (target_user_id, changed_at desc);

create function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'display_name', ''));

  -- Public sign-up can ONLY create MEMBER. OWNER/ADMIN require owner action.
  insert into public.user_roles (user_id, role)
  values (new.id, 'member');

  return new;
end;
$$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

revoke all on function public.handle_new_user() from public, anon, authenticated;

create function public.current_app_role()
returns public.app_role
language sql
stable
security definer
set search_path = ''
as $$
  select ur.role
  from public.user_roles as ur
  where ur.user_id = auth.uid()
  limit 1;
$$;

create function public.owner_assign_role(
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
begin
  if auth.uid() is null or public.current_app_role() is distinct from 'owner' then
    raise exception 'Only OWNER can assign roles';
  end if;

  if target_user_id is null or new_role is null then
    raise exception 'Target user and role are required';
  end if;

  select role into prior_role
  from public.user_roles
  where user_id = target_user_id
  for update;

  if not found then
    raise exception 'Target user has no role record';
  end if;

  update public.user_roles
  set role = new_role,
      assigned_by = auth.uid(),
      assigned_at = now()
  where user_id = target_user_id;

  insert into public.role_audit_log
    (target_user_id, old_role, new_role, changed_by)
  values
    (target_user_id, prior_role, new_role, auth.uid());
end;
$$;

alter table public.profiles enable row level security;
alter table public.user_roles enable row level security;
alter table public.role_audit_log enable row level security;

create policy "profiles_select_self"
  on public.profiles for select
  to authenticated
  using (id = auth.uid());

create policy "profiles_update_self"
  on public.profiles for update
  to authenticated
  using (id = auth.uid())
  with check (id = auth.uid());

create policy "user_roles_select_self_or_owner"
  on public.user_roles for select
  to authenticated
  using (user_id = auth.uid() or public.current_app_role() = 'owner');

create policy "role_audit_owner_read"
  on public.role_audit_log for select
  to authenticated
  using (public.current_app_role() = 'owner');

revoke all on public.role_audit_log from anon, authenticated;
grant select on public.role_audit_log to authenticated;
revoke insert, update, delete on public.user_roles from anon, authenticated;
grant select on public.user_roles to authenticated;
revoke insert, delete on public.profiles from anon, authenticated;
grant select on public.profiles to authenticated;
grant update (display_name, updated_at) on public.profiles to authenticated;
revoke all on function public.owner_assign_role(uuid, public.app_role) from public, anon;
grant execute on function public.owner_assign_role(uuid, public.app_role) to authenticated;
revoke all on function public.current_app_role() from public, anon;
grant execute on function public.current_app_role() to authenticated;

-- IMPORTANT OWNER bootstrap:
-- 1. Create the first OWNER's Auth user privately in Supabase Auth.
-- 2. Obtain that Auth user's UUID from the new project's Auth dashboard.
-- 3. Execute a one-time, operator-controlled INSERT as database owner:
--    INSERT INTO public.user_roles (user_id, role)
--    VALUES ('<FIRST_OWNER_AUTH_UUID>', 'owner');
-- Never expose a public OWNER bootstrap endpoint or hard-code credentials.

