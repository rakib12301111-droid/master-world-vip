-- Disposable PostgreSQL test for the NEW-project security privilege proposal.
-- Run only in an empty disposable PostgreSQL database; never Production.
\set ON_ERROR_STOP on
create extension if not exists pgcrypto;
do $$ begin
  if not exists(select 1 from pg_roles where rolname='anon') then create role anon nologin; end if;
  if not exists(select 1 from pg_roles where rolname='authenticated') then create role authenticated nologin; end if;
  if not exists(select 1 from pg_roles where rolname='service_role') then create role service_role nologin bypassrls; end if;
end $$;
create schema if not exists auth;
create or replace function auth.uid() returns uuid language sql stable as
$$ select nullif(current_setting('request.jwt.claim.sub',true),'')::uuid $$;
create table auth.users(id uuid primary key,email text);
grant usage on schema auth to anon,authenticated,service_role;
grant execute on function auth.uid() to anon,authenticated,service_role;

\i supabase/new-project-migrations/20261130120000_secure_role_auth_foundation.sql
\i supabase/new-project-migrations/20261201090000_work_entitlement_foundation.sql
\i supabase/new-project-migrations/20261204073000_admin_permission_scopes.sql
\i supabase/proposals/20261212_profiles_and_security_definer_exec_review.sql

insert into auth.users(id,email) values
 ('00000000-0000-4000-8000-000000000001','owner@mwvip.invalid'),
 ('00000000-0000-4000-8000-000000000002','admin@mwvip.invalid'),
 ('00000000-0000-4000-8000-000000000003','member@mwvip.invalid');
insert into public.user_roles(user_id,role) values
 ('00000000-0000-4000-8000-000000000001','OWNER'),
 ('00000000-0000-4000-8000-000000000002','ADMIN'),
 ('00000000-0000-4000-8000-000000000003','MEMBER');
insert into public.profiles(user_id,display_name) values
 ('00000000-0000-4000-8000-000000000001','Synthetic Owner'),
 ('00000000-0000-4000-8000-000000000002','Synthetic Admin'),
 ('00000000-0000-4000-8000-000000000003','Synthetic Member');

-- Permission shape: anon denied; authenticated allowed only for app RPCs; profiles
-- retains SELECT/UPDATE but loses TRUNCATE/REFERENCES/TRIGGER.
do $$
begin
 if has_function_privilege('anon','public.current_admin_permission_scopes()','EXECUTE')
 or has_function_privilege('anon','public.owner_list_admin_permission_scopes()','EXECUTE')
 or has_function_privilege('anon','public.owner_manage_admin_permission_scope(uuid,text,boolean)','EXECUTE')
 or has_function_privilege('anon','public.set_designated_free_admin(uuid,bigint,uuid)','EXECUTE')
 then raise exception 'Anonymous EXECUTE unexpectedly allowed'; end if;
 if not has_function_privilege('authenticated','public.current_admin_permission_scopes()','EXECUTE')
 or not has_function_privilege('authenticated','public.owner_list_admin_permission_scopes()','EXECUTE')
 or not has_function_privilege('authenticated','public.owner_manage_admin_permission_scope(uuid,text,boolean)','EXECUTE')
 or not has_function_privilege('authenticated','public.set_designated_free_admin(uuid,bigint,uuid)','EXECUTE')
 then raise exception 'Required authenticated RPC EXECUTE missing'; end if;
 if not has_table_privilege('authenticated','public.profiles','SELECT')
 or not has_table_privilege('authenticated','public.profiles','UPDATE')
 or has_table_privilege('authenticated','public.profiles','TRUNCATE')
 or has_table_privilege('authenticated','public.profiles','REFERENCES')
 or has_table_privilege('authenticated','public.profiles','TRIGGER')
 then raise exception 'Profiles privilege contract failed'; end if;
 if has_table_privilege('anon','public.profiles','SELECT')
 or has_table_privilege('anon','public.profiles','UPDATE')
 then raise exception 'Anon can access profiles'; end if;
end $$;

set role authenticated;
select set_config('request.jwt.claim.sub','00000000-0000-4000-8000-000000000001',false);
do $$
declare scopes text[]; row_count integer;
begin
 scopes:=public.current_admin_permission_scopes();
 if scopes <> array['*']::text[] then raise exception 'OWNER scope should be wildcard'; end if;
 select count(*) into row_count from public.owner_list_admin_permission_scopes();
 if row_count<>0 then raise exception 'Expected initially empty ADMIN scopes'; end if;
 if public.owner_manage_admin_permission_scope('00000000-0000-4000-8000-000000000002','work.read',true) is not true
 then raise exception 'OWNER could not grant allowlisted ADMIN scope'; end if;
 if public.set_designated_free_admin('00000000-0000-4000-8000-000000000002',100,'00000000-0000-4000-8000-000000000001') is not null
 then raise exception 'Unexpected return value'; end if;
end $$;

select set_config('request.jwt.claim.sub','00000000-0000-4000-8000-000000000002',false);
do $$
declare scopes text[]; denied boolean:=false;
begin
 scopes:=public.current_admin_permission_scopes();
 if scopes <> array['work.read']::text[] then raise exception 'ADMIN scope list mismatch'; end if;
 begin perform * from public.owner_list_admin_permission_scopes();
 exception when others then denied:=true; end;
 if not denied then raise exception 'ADMIN unexpectedly called OWNER-only list RPC'; end if;
 denied:=false;
 begin perform public.owner_manage_admin_permission_scope('00000000-0000-4000-8000-000000000002','wallet.read',true);
 exception when others then denied:=true; end;
 if not denied then raise exception 'ADMIN unexpectedly granted own scope'; end if;
 denied:=false;
 begin perform public.set_designated_free_admin('00000000-0000-4000-8000-000000000002',100,'00000000-0000-4000-8000-000000000002');
 exception when others then denied:=true; end;
 if not denied then raise exception 'ADMIN unexpectedly called OWNER-only free-admin setter'; end if;
end $$;

select set_config('request.jwt.claim.sub','00000000-0000-4000-8000-000000000003',false);
do $$
declare scopes text[]; denied boolean:=false; visible_rows integer;
begin
 scopes:=public.current_admin_permission_scopes();
 if cardinality(scopes)<>0 then raise exception 'MEMBER unexpectedly has ADMIN scopes'; end if;
 begin perform * from public.owner_list_admin_permission_scopes();
 exception when others then denied:=true; end;
 if not denied then raise exception 'MEMBER unexpectedly called OWNER-only list RPC'; end if;
 select count(*) into visible_rows from public.profiles;
 if visible_rows<>1 then raise exception 'MEMBER can see % profile rows, expected own row only',visible_rows; end if;
 update public.profiles set display_name='Updated own profile';
 if not found then raise exception 'MEMBER could not update own profile'; end if;
end $$;
reset role;

-- A non-owner must not alter another user's profile; RLS update affects zero rows.
set role authenticated;
select set_config('request.jwt.claim.sub','00000000-0000-4000-8000-000000000003',false);
do $$ declare affected integer; begin
 update public.profiles set display_name='Cross-role write' where user_id='00000000-0000-4000-8000-000000000001';
 get diagnostics affected = row_count;
 if affected<>0 then raise exception 'Cross-user profile update unexpectedly changed % rows',affected; end if;
end $$;
reset role;

-- OWNER/ADMIN/MEMBER test identities and all rows are synthetic; database is disposable.
select 'SECURITY_PERMISSION_DISPOSABLE_TEST=PASS' as result;
