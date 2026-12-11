-- Single fail-closed source of truth for the MASTER WORLD VIP Login Release.
-- The browser reads only the boolean status through auth-release-status.
-- The role-gate Edge Function independently checks this same value before role access.
create schema if not exists mwvip_private;

create table if not exists mwvip_private.auth_release_control (
  singleton boolean primary key default true check (singleton is true),
  auth_release_enabled boolean not null default false,
  updated_at timestamptz not null default now()
);

insert into mwvip_private.auth_release_control(singleton, auth_release_enabled)
values (true, false)
on conflict (singleton) do nothing;

alter table mwvip_private.auth_release_control enable row level security;
revoke all on table mwvip_private.auth_release_control from public, anon, authenticated, service_role;

create or replace function public.get_auth_release_enabled()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(
    (
      select control.auth_release_enabled
      from mwvip_private.auth_release_control as control
      where control.singleton is true
    ),
    false
  );
$$;

revoke all on function public.get_auth_release_enabled() from public, anon, authenticated;
grant execute on function public.get_auth_release_enabled() to service_role;
