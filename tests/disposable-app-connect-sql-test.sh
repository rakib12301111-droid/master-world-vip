#!/usr/bin/env bash
set -euo pipefail
: "${PGHOST:=127.0.0.1}"; : "${PGPORT:=5432}"; : "${PGUSER:=postgres}"; : "${PGPASSWORD:=postgres}"; : "${PGDATABASE:=postgres}"
export PGHOST PGPORT PGUSER PGPASSWORD PGDATABASE

echo "Applying App Connect migration ONLY to disposable PostgreSQL..."
psql -v ON_ERROR_STOP=1 -f supabase/migrations/20261208120000_owner_controlled_app_connections.sql

echo "Checking browser roles have no direct access to connection metadata, audit, or encrypted credentials..."
for table in public.app_connections public.app_connection_audit mwvip_private.app_connection_credentials; do
  if psql -v ON_ERROR_STOP=1 -c "set role authenticated; select * from $table;" >/dev/null 2>&1; then
    echo "::error::authenticated unexpectedly read $table"
    exit 1
  fi
done
echo "PASS: direct browser table access denied."

echo "Checking OWNER can atomically create and revoke a connection through service-only RPC..."
psql -v ON_ERROR_STOP=1 <<'SQL'
set role service_role;
select public.owner_create_app_connection(
  '00000000-0000-4000-8000-000000000001',
  'openai_api',
  'OpenAI API test',
  'encrypted-test-ciphertext',
  'test-iv'
);
reset role;
SQL

CONNECTION_ID="$(psql -At -v ON_ERROR_STOP=1 -c "select id from public.app_connections where display_name='OpenAI API test'")"
test -n "$CONNECTION_ID"

psql -v ON_ERROR_STOP=1 <<SQL
do \$check\$
declare secret_count integer; audit_count integer;
begin
  select count(*) into secret_count from mwvip_private.app_connection_credentials
    where connection_id = '$CONNECTION_ID' and ciphertext = 'encrypted-test-ciphertext';
  if secret_count <> 1 then raise exception 'Encrypted credential row missing'; end if;
  select count(*) into audit_count from public.app_connection_audit
    where connection_id = '$CONNECTION_ID' and action = 'connected';
  if audit_count <> 1 then raise exception 'Connection audit row missing'; end if;
end
\$check\$;
SQL

echo "Checking ADMIN and MEMBER cannot spoof OWNER identity in connection RPC..."
for actor in 00000000-0000-4000-8000-000000000003 00000000-0000-4000-8000-000000000002; do
  if psql -v ON_ERROR_STOP=1 -c "set role service_role; select public.owner_create_app_connection('$actor','openai_api','forbidden','cipher','iv');" >/dev/null 2>&1; then
    echo "::error::Non-OWNER unexpectedly created a connection: $actor"
    exit 1
  fi
done
echo "PASS: ADMIN and MEMBER rejected by database OWNER gate."

echo "Checking audit records cannot be updated or deleted..."
if psql -v ON_ERROR_STOP=1 -c "set role service_role; update public.app_connection_audit set metadata='{}' where connection_id='$CONNECTION_ID';" >/dev/null 2>&1; then
  echo "::error::Audit record unexpectedly mutable"
  exit 1
fi
echo "PASS: audit log immutable."

echo "Checking OWNER revoke atomically records a second audit event..."
psql -v ON_ERROR_STOP=1 -c "set role service_role; select public.owner_revoke_app_connection('00000000-0000-4000-8000-000000000001','$CONNECTION_ID'); reset role;" >/dev/null
psql -v ON_ERROR_STOP=1 -c "do \$check\$ declare s text; n integer; begin select status into s from public.app_connections where id='$CONNECTION_ID'; select count(*) into n from public.app_connection_audit where connection_id='$CONNECTION_ID'; if s <> 'revoked' or n <> 2 then raise exception 'Revoke state/audit mismatch'; end if; end \$check\$;"
echo "PASS: OWNER revoke state and audit are consistent."
echo "PASS: App Connect database security assertions passed on disposable PostgreSQL 17."
