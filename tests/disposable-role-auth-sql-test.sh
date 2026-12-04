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
 ('00000000-0000-4000-8000-000000000002', 'member-test@example.invalid'),
 ('00000000-0000-4000-8000-000000000003', 'admin-test@example.invalid'),
 ('00000000-0000-4000-8000-000000000004', 'other-admin-test@example.invalid');
insert into public.user_roles (user_id, role) values
 ('00000000-0000-4000-8000-000000000001', 'OWNER'),
 ('00000000-0000-4000-8000-000000000002', 'MEMBER'),
 ('00000000-0000-4000-8000-000000000003', 'ADMIN'),
 ('00000000-0000-4000-8000-000000000004', 'ADMIN');
insert into public.profiles (user_id, display_name) values
 ('00000000-0000-4000-8000-000000000001', 'Owner Test'),
 ('00000000-0000-4000-8000-000000000002', 'Member Test');
SQL

echo "Applying Auto Work entitlement migration ONLY to disposable PostgreSQL..."
psql -v ON_ERROR_STOP=1 -f supabase/migrations/20261201090000_work_entitlement_foundation.sql

echo "Configuring exactly one designated Free Admin and one verified Paid Member..."
psql -v ON_ERROR_STOP=1 <<'SQL'
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
select public.set_designated_free_admin(
  '00000000-0000-4000-8000-000000000003',
  25,
  '00000000-0000-4000-8000-000000000001'
);
commit;
set role service_role;
select public.grant_verified_paid_work_entitlement(
  '00000000-0000-4000-8000-000000000002',
  100,
  now() - interval '1 minute',
  now() + interval '30 days',
  'disposable-payment-ref-001',
  now(),
  '00000000-0000-4000-8000-000000000001'
);
reset role;
SQL

echo "Checking the one-Admin Free Plan and verified Paid Plan rules..."
psql -v ON_ERROR_STOP=1 <<'SQL'
do $check$
declare free_count integer; paid_count integer; free_admin uuid;
begin
  select count(*), (array_agg(user_id))[1] into free_count, free_admin
  from public.work_entitlements where plan_code='ADMIN_FREE' and status='active';
  if free_count <> 1 or free_admin <> '00000000-0000-4000-8000-000000000003' then
    raise exception 'Expected exactly the designated Admin to have Free Plan';
  end if;
  select count(*) into paid_count
  from public.work_entitlements
  where user_id='00000000-0000-4000-8000-000000000002'
    and plan_code='PAID' and status='active'
    and payment_reference='disposable-payment-ref-001'
    and payment_verified_at is not null;
  if paid_count <> 1 then raise exception 'Verified Paid Plan was not granted'; end if;
  if exists (select 1 from public.work_entitlements where user_id='00000000-0000-4000-8000-000000000004' and plan_code='ADMIN_FREE') then
    raise exception 'Other Admin unexpectedly received Free Plan';
  end if;
end $check$;
SQL

echo "Checking Free Plan cannot be granted to a Member..."
if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
select public.set_designated_free_admin(
  '00000000-0000-4000-8000-000000000002',
  25,
  '00000000-0000-4000-8000-000000000001'
);
commit;
SQL
then
  echo "::error::Member unexpectedly received the designated Admin Free Plan"
  exit 1
fi
echo "PASS: Member Free Plan grant rejected."

echo "Checking a non-OWNER cannot spoof the OWNER actor UUID..."
if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000002', true);
select public.set_designated_free_admin(
  '00000000-0000-4000-8000-000000000004',
  25,
  '00000000-0000-4000-8000-000000000001'
);
commit;
SQL
then
  echo "::error::Non-OWNER spoofed the OWNER actor UUID"
  exit 1
fi
echo "PASS: non-OWNER cannot spoof the OWNER actor UUID."

echo "Checking a second Admin cannot receive ADMIN_FREE directly..."
if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
set role service_role;
insert into public.work_entitlements(user_id,plan_code,status,quota_limit)
values ('00000000-0000-4000-8000-000000000004','ADMIN_FREE','active',25);
SQL
then
  echo "::error::Non-designated Admin unexpectedly received ADMIN_FREE"
  exit 1
fi
echo "PASS: non-designated Admin Free Plan rejected."

echo "Checking unverified Paid Plan and duplicate payment replay are rejected..."
if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
set role service_role;
insert into public.work_entitlements(user_id,plan_code,status,quota_limit,payment_reference)
values ('00000000-0000-4000-8000-000000000004','PAID','active',100,'unverified-ref');
SQL
then
  echo "::error::Unverified Paid Plan unexpectedly accepted"
  exit 1
fi
if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
set role service_role;
select public.grant_verified_paid_work_entitlement(
  '00000000-0000-4000-8000-000000000004',100,now(),now()+interval '30 days',
  'disposable-payment-ref-001',now(),'00000000-0000-4000-8000-000000000001'
);
SQL
then
  echo "::error::Duplicate payment reference unexpectedly granted a second entitlement"
  exit 1
fi
echo "PASS: unverified payment and duplicate payment reference rejected."

echo "Checking authenticated clients cannot read or modify entitlement/config tables..."
if psql -v ON_ERROR_STOP=1 -c "set role authenticated; select * from public.work_entitlements;" >/dev/null 2>&1; then
  echo "::error::authenticated unexpectedly read work_entitlements"
  exit 1
fi
if psql -v ON_ERROR_STOP=1 -c "set role authenticated; insert into public.work_entitlements(user_id,plan_code,status,quota_limit) values ('00000000-0000-4000-8000-000000000002','ADMIN_FREE','active',5);" >/dev/null 2>&1; then
  echo "::error::authenticated unexpectedly wrote work_entitlements"
  exit 1
fi
echo "PASS: browser roles cannot read or mutate Work entitlement data."

echo "PASS: Auth/RLS and Auto Work entitlement SQL assertions passed on disposable PostgreSQL 17."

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

echo "Applying ADMIN permission scope migration ONLY to disposable PostgreSQL..."
psql -v ON_ERROR_STOP=1 -f supabase/migrations/20261204073000_admin_permission_scopes.sql

echo "Checking OWNER grant, ADMIN scope isolation, MEMBER denial and no self-escalation..."
psql -v ON_ERROR_STOP=1 <<'SQL'
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
select public.owner_manage_admin_permission_scope(
  '00000000-0000-4000-8000-000000000003',
  'work.read',
  true
);
commit;
SQL

psql -v ON_ERROR_STOP=1 <<'SQL'
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000003', true);
do $check$
declare scopes text[];
begin
  scopes := public.current_admin_permission_scopes();
  if scopes <> array['work.read']::text[] then
    raise exception 'ADMIN did not receive exactly the OWNER-granted scope: %', scopes;
  end if;
end
$check$;
rollback;
SQL

psql -v ON_ERROR_STOP=1 <<'SQL'
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000002', true);
do $check$
begin
  if cardinality(public.current_admin_permission_scopes()) <> 0 then
    raise exception 'MEMBER unexpectedly received ADMIN permission scopes';
  end if;
end
$check$;
rollback;
SQL

if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000003', true);
select public.owner_manage_admin_permission_scope(
  '00000000-0000-4000-8000-000000000004',
  'ads.read',
  true
);
commit;
SQL
then
  echo "::error::ADMIN unexpectedly granted permissions to another Admin"
  exit 1
fi
echo "PASS: ADMIN cannot grant or escalate another Admin's permissions."

if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000003', true);
select * from public.admin_permission_scopes;
commit;
SQL
then
  echo "::error::ADMIN unexpectedly read the private permission scope table directly"
  exit 1
fi
echo "PASS: browser roles cannot directly read the permission scope ledger."

if psql -v ON_ERROR_STOP=1 <<'SQL' >/dev/null 2>&1
begin;
set local role authenticated;
select set_config('request.jwt.claim.sub', '00000000-0000-4000-8000-000000000001', true);
select public.owner_manage_admin_permission_scope(
  '00000000-0000-4000-8000-000000000003',
  'roles.manage',
  true
);
commit;
SQL
then
  echo "::error::An out-of-allowlist privileged scope was accepted"
  exit 1
fi
echo "PASS: out-of-allowlist privileged scopes rejected."
echo "PASS: ADMIN permission scope assertions passed on disposable PostgreSQL 17."

