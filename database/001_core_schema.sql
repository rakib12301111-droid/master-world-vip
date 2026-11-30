-- MASTER WORLD VIP clean architecture — initial schema draft
-- STATUS: NOT APPLIED. Review and validate in a disposable project first.
-- Roles are stored server-side. Never trust user_metadata or client-submitted role values.

create schema if not exists app_private;
revoke all on schema app_private from public, anon, authenticated;
grant usage on schema app_private to authenticated;

create table if not exists app_private.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('OWNER','ADMIN','MEMBER')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

revoke all on app_private.user_roles from public, anon, authenticated;

create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.profiles force row level security;

revoke all on public.profiles from anon, public;
grant select, update on public.profiles to authenticated;

-- SECURITY DEFINER is narrowly scoped, has a fixed search_path, and reads only
-- the private role mapping. Review function ownership and grants before applying.
create or replace function app_private.current_app_role()
returns text
language sql
stable
security definer
set search_path = ''
as $$
  select ur.role
  from app_private.user_roles as ur
  where ur.user_id = (select auth.uid())
$$;

revoke all on function app_private.current_app_role() from public, anon;
grant execute on function app_private.current_app_role() to authenticated;

create policy "profile owner can read own profile"
on public.profiles for select to authenticated
using (user_id = (select auth.uid()));

create policy "profile owner can update own profile"
on public.profiles for update to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

-- OWNER-only and ADMIN-only operations must be implemented as narrowly scoped
-- server-side functions/endpoints with explicit role checks. Do not expose
-- user_roles to clients and do not permit self-role assignment.
-- OWNER bootstrap must be performed out-of-band by a trusted operator after
-- verifying the intended Auth UUID. Never bootstrap OWNER from public signup.
