\set ON_ERROR_STOP on
\i supabase/new-project-migrations/20261212143000_auth_release_control.sql

do $$
declare
  current_flag boolean;
begin
  if not exists (
    select 1 from pg_class c
    join pg_namespace n on n.oid=c.relnamespace
    where n.nspname='mwvip_private'
      and c.relname='auth_release_control'
      and c.relrowsecurity
  ) then
    raise exception 'Release control table must have RLS enabled';
  end if;

  if has_table_privilege('anon','mwvip_private.auth_release_control','SELECT')
     or has_table_privilege('authenticated','mwvip_private.auth_release_control','SELECT')
     or has_table_privilege('service_role','mwvip_private.auth_release_control','SELECT') then
    raise exception 'Direct table SELECT must be denied to API roles';
  end if;

  if has_function_privilege('anon','public.get_auth_release_enabled()','EXECUTE')
     or has_function_privilege('authenticated','public.get_auth_release_enabled()','EXECUTE') then
    raise exception 'Anonymous/authenticated RPC EXECUTE must be denied';
  end if;
  if not has_function_privilege('service_role','public.get_auth_release_enabled()','EXECUTE') then
    raise exception 'service_role must be able to read release status';
  end if;

  current_flag := public.get_auth_release_enabled();
  if current_flag is distinct from false then
    raise exception 'New release control must default to OFF';
  end if;
end $$;

set role service_role;
do $$
declare current_flag boolean;
begin
  current_flag := public.get_auth_release_enabled();
  if current_flag is distinct from false then
    raise exception 'service_role did not read OFF state';
  end if;
end $$;
reset role;

-- Simulate the trusted database owner changing the single source of truth.
update mwvip_private.auth_release_control
set auth_release_enabled=true, updated_at=now()
where singleton is true;

set role service_role;
do $$
declare current_flag boolean;
begin
  current_flag := public.get_auth_release_enabled();
  if current_flag is distinct from true then
    raise exception 'service_role did not read the ON test state';
  end if;
end $$;
reset role;

update mwvip_private.auth_release_control
set auth_release_enabled=false, updated_at=now()
where singleton is true;

do $$
begin
  if public.get_auth_release_enabled() is distinct from false then
    raise exception 'Release control was not returned to OFF after test';
  end if;
end $$;

select 'AUTH_RELEASE_CONTROL_DISPOSABLE_RESTORE_REPLAY=PASS' as result;
