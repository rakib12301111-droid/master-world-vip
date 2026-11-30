#!/usr/bin/env bash
set -euo pipefail

: "${PGHOST:=127.0.0.1}"
: "${PGPORT:=5432}"
: "${PGUSER:=postgres}"
: "${PGPASSWORD:=postgres}"
: "${PGDATABASE:=postgres}"
export PGHOST PGPORT PGUSER PGPASSWORD PGDATABASE

echo "Preparing disposable PostgreSQL 17 Auth compatibility surface..."
psql -v ON_ERROR_STOP=1 <<'SQL'
create role anon nologin;
create role authenticated nologin;
create role service_role nologin bypassrls;
create schema auth;
create table auth.users (
  id uuid primary key,
  email text unique
);
create function auth.uid()
returns uuid
language sql
stable
as $$
  select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid
$$;
grant usage on schema auth to anon, authenticated, service_role;
grant execute on function auth.uid() to anon, authenticated, service_role;
SQL

echo "Applying pending migration ONLY to disposable PostgreSQL..."
psql -v ON_ERROR_STOP=1 -f supabase/migrations/20261130120000_secure_role_auth_foundation.sql

echo "Seeding two disposable identities and profiles..."
psql -v ON_ERROR_STOP=1 <<'SQL'
insert into auth.users (id, email) values
 ('00000000-0000-4000-8000-000000000001', 'owner-test@example.invalid'),
 ('00000000-0000-4000-8000-000000000002', 'member-test@example.invalid');
insert into public.user_roles (user_id, role) values
 ('00000000-0000-4000-8000-000000000001', 'OWNER'),
 ('00000000-0000-4000-8000-000000000002', 'MEMBER');
insert into public.profiles (user_id, display_name) values
 ('00000000-0000-4000-8000-000000000001', 'Owner Test'),
 ('00000000-0000-4000-8000-000000000002', 'Member Test');
SQL

echo "Checking role-map is inaccessible to authenticated clients..."
if psql -v ON_ERROR_STOP=1 -c "set role authenticated; select * from public.user_roles;" >/dev/null 2>&1; then
  echo "::error::authenticated unexpectedly read public.user_roles"
  exit 1
fi
echo "PASS: authenticated cannot read public.user_roles."

echo "Checking profile owner isolation and permitted self-update..."
psql -v ON_ERROR_STOP=1 <<'SQL'
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
do $$
declare own_count integer; other_count integer;
begin
  select count(*) into own_count from public.profiles;
  if own_count <> 1 then raise exception 'Expected exactly one own profile, got %', own_count; end if;
  update public.profiles set display_name = 'Owner Updated'
    where user_id = auth.uid();
  get diagnostics other_count = row_count;
  if other_count <> 1 then raise exception 'Expected one own profile update, got %', other_count; end if;
  update public.profiles set display_name = 'Should Not Change'
    where user_id = '00000000-0000-4000-8000-000000000002';
  get diagnostics other_count = row_count;
  if other_count <> 0 then raise exception 'Cross-user profile update unexpectedly affected % rows', other_count; end if;
end $$;
rollback;
SQL

echo "Checking profile user_id cannot be reassigned..."
if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
update public.profiles
set user_id = '00000000-0000-4000-8000-000000000002'
where user_id = auth.uid();
commit;
SQL
then
  echo "::error::authenticated unexpectedly reassigned profile ownership"
  exit 1
fi
echo "PASS: profile ownership reassignment rejected by RLS WITH CHECK."

echo "PASS: migration executes on disposable PostgreSQL 17; role-map and profile RLS assertions passed."
