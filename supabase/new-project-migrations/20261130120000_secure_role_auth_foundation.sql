-- MASTER WORLD VIP secure Auth/role foundation
-- STATUS: SOURCE ONLY. NOT APPLIED TO ANY DATABASE.
-- Target: new project arjgfuerunsxkonfkord. Never run against old Production.
-- Roles are assigned only by a trusted operator; no public signup/self-promotion.

create table if not exists public.user_roles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  role text not null check (role in ('OWNER','ADMIN','MEMBER')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_roles enable row level security;
alter table public.user_roles force row level security;
revoke all on public.user_roles from public, anon, authenticated;
grant all on public.user_roles to service_role;

create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;
alter table public.profiles force row level security;
revoke all on public.profiles from public, anon;
grant select, update on public.profiles to authenticated;

drop policy if exists "profile owner can read own profile" on public.profiles;
create policy "profile owner can read own profile"
on public.profiles for select to authenticated
using (user_id = (select auth.uid()));

drop policy if exists "profile owner can update own profile" on public.profiles;
create policy "profile owner can update own profile"
on public.profiles for update to authenticated
using (user_id = (select auth.uid()))
with check (user_id = (select auth.uid()));

-- No client grants or policies are created for user_roles.
-- Edge Function role-gate uses service_role only after validating the caller's JWT.
-- Never put service_role key in browser code.
-- Assign OWNER/ADMIN/MEMBER rows only after verifying the corresponding Auth UUID.
