#!/usr/bin/env bash
# Disposable-only tests for the four OWNER/ADMIN permission SECURITY DEFINER RPCs.
set -euo pipefail
: "${API_URL:?}" "${DB_URL:?}" "${ANON_KEY:?}" "${SERVICE_ROLE_KEY:?}"
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
password="$(openssl rand -hex 32)"

create_user() {
  curl -fsS "$API_URL/auth/v1/admin/users" -H "apikey: $SERVICE_ROLE_KEY" \
    -H "Authorization: Bearer $SERVICE_ROLE_KEY" -H "Content-Type: application/json" \
    -d "$(jq -n --arg e "$1" --arg p "$password" '{email:$e,password:$p,email_confirm:true}')" | jq -er .id
}
sign_in() {
  curl -fsS "$API_URL/auth/v1/token?grant_type=password" -H "apikey: $ANON_KEY" \
    -H "Content-Type: application/json" -d "$(jq -n --arg e "$1" --arg p "$password" '{email:$e,password:$p}')" | jq -er .access_token
}
rpc() {
  local token="$1" fn="$2" body="$3"
  curl -sS -o "$tmp/out.json" -w '%{http_code}' -X POST "$API_URL/rest/v1/rpc/$fn" \
    -H "apikey: $ANON_KEY" -H "Authorization: Bearer $token" \
    -H "Content-Type: application/json" --data "$body"
}
expect_rpc_ok() {
  local token="$1" fn="$2" body="$3" filter="$4" label="$5" code
  code="$(rpc "$token" "$fn" "$body")"
  if [[ "$code" != 200 ]] || ! jq -e "$filter" "$tmp/out.json" >/dev/null; then
    echo "FAIL $label HTTP=$code"; cat "$tmp/out.json"; exit 1
  fi
  echo "PASS $label"
}
expect_rpc_denied() {
  local token="$1" fn="$2" body="$3" label="$4" code
  code="$(rpc "$token" "$fn" "$body")"
  if [[ "$code" == 2* ]]; then echo "FAIL $label unexpectedly HTTP=$code"; cat "$tmp/out.json"; exit 1; fi
  echo "PASS $label denied HTTP=$code"
}

OWNER_ID="$(create_user owner-sdef-ci@example.test)"
ADMIN_ID="$(create_user admin-sdef-ci@example.test)"
MEMBER_ID="$(create_user member-sdef-ci@example.test)"
OWNER_TOKEN="$(sign_in owner-sdef-ci@example.test)"
ADMIN_TOKEN="$(sign_in admin-sdef-ci@example.test)"
MEMBER_TOKEN="$(sign_in member-sdef-ci@example.test)"
ANON_TOKEN="$ANON_KEY"

# Prove the direct Auth token endpoint issues a disposable JWT while the shared
# application Login Release remains OFF, then prove the protected route rejects it.
psql "$DB_URL" -X -v ON_ERROR_STOP=1 -tAc "select auth_release_enabled=false from mwvip_private.auth_release_control where singleton=true" | grep -qx t
echo "PASS: disposable Login Release flag is OFF before direct Auth sign-in test."
code="$(curl -sS -o "$tmp/role-gate.json" -w '%{http_code}' -X POST "$API_URL/functions/v1/role-gate" \
  -H "apikey: $ANON_KEY" -H "Authorization: Bearer $OWNER_TOKEN" \
  -H "Content-Type: application/json" --data '{}')"
if [[ "$code" != 423 ]]; then echo "FAIL direct Auth JWT must be blocked by app route while release OFF: HTTP=$code"; cat "$tmp/role-gate.json"; exit 1; fi
echo "PASS: Auth-issued disposable JWT is blocked by role-gate HTTP=423 while Login Release OFF."

psql "$DB_URL" -X -v ON_ERROR_STOP=1 -v owner_id="$OWNER_ID" -v admin_id="$ADMIN_ID" -v member_id="$MEMBER_ID" <<'SQL'
insert into public.user_roles(user_id,role) values
  (:'owner_id'::uuid,'OWNER'),(:'admin_id'::uuid,'ADMIN'),(:'member_id'::uuid,'MEMBER');
SQL

# Explicitly record the separation between Auth token issuance and app release.
echo "INFO: disposable password sign-in produced JWTs while app Login Release remains OFF; test protected app routes separately."
expect_rpc_ok "$OWNER_TOKEN" current_admin_permission_scopes '{}' '.[0]=="*"' "OWNER receives governance scope"
expect_rpc_ok "$ADMIN_TOKEN" current_admin_permission_scopes '{}' 'length==0' "ADMIN starts with no ungranted scopes"
expect_rpc_ok "$MEMBER_TOKEN" current_admin_permission_scopes '{}' 'length==0' "MEMBER receives no ADMIN scopes"
expect_rpc_ok "$OWNER_TOKEN" owner_list_admin_permission_scopes '{}' 'type=="array"' "OWNER may list ADMIN scopes"

expect_rpc_ok "$OWNER_TOKEN" owner_manage_admin_permission_scope \
  "{\"p_admin_user_id\":\"$ADMIN_ID\",\"p_scope_code\":\"orders.read\",\"p_enabled\":true}" \
  ' .==true ' "OWNER grants allow-listed scope"
expect_rpc_ok "$ADMIN_TOKEN" current_admin_permission_scopes '{}' 'index("orders.read")>=0' "ADMIN receives only granted scope"
expect_rpc_ok "$OWNER_TOKEN" owner_manage_admin_permission_scope \
  "{\"p_admin_user_id\":\"$ADMIN_ID\",\"p_scope_code\":\"orders.read\",\"p_enabled\":false}" \
  '.==false' "OWNER revokes disposable test scope"

expect_rpc_denied "$ADMIN_TOKEN" owner_list_admin_permission_scopes '{}' "ADMIN cannot list all ADMIN scopes"
expect_rpc_denied "$MEMBER_TOKEN" owner_list_admin_permission_scopes '{}' "MEMBER cannot list ADMIN scopes"
expect_rpc_denied "$ADMIN_TOKEN" owner_manage_admin_permission_scope \
  "{\"p_admin_user_id\":\"$ADMIN_ID\",\"p_scope_code\":\"orders.read\",\"p_enabled\":true}" "ADMIN cannot manage scopes"
expect_rpc_denied "$MEMBER_TOKEN" owner_manage_admin_permission_scope \
  "{\"p_admin_user_id\":\"$ADMIN_ID\",\"p_scope_code\":\"orders.read\",\"p_enabled\":true}" "MEMBER cannot manage scopes"
expect_rpc_denied "$OWNER_TOKEN" owner_manage_admin_permission_scope \
  "{\"p_admin_user_id\":\"$ADMIN_ID\",\"p_scope_code\":\"root.access\",\"p_enabled\":true}" "OWNER cannot grant unknown scope"
expect_rpc_denied "$OWNER_TOKEN" owner_manage_admin_permission_scope \
  "{\"p_admin_user_id\":\"$MEMBER_ID\",\"p_scope_code\":\"orders.read\",\"p_enabled\":true}" "OWNER cannot grant scope to MEMBER"

code="$(rpc "$OWNER_TOKEN" set_designated_free_admin "{\"p_user_id\":\"$ADMIN_ID\",\"p_quota_limit\":17,\"p_actor_user_id\":\"$OWNER_ID\"}")"
if [[ "$code" != 200 && "$code" != 204 ]]; then echo "FAIL OWNER designates existing ADMIN HTTP=$code"; cat "$tmp/out.json"; exit 1; fi
echo "PASS OWNER designates existing ADMIN in Disposable HTTP=$code"
expect_rpc_denied "$ADMIN_TOKEN" set_designated_free_admin \
  "{\"p_user_id\":\"$ADMIN_ID\",\"p_quota_limit\":19,\"p_actor_user_id\":\"$ADMIN_ID\"}" "ADMIN cannot designate free ADMIN"
expect_rpc_denied "$MEMBER_TOKEN" set_designated_free_admin \
  "{\"p_user_id\":\"$ADMIN_ID\",\"p_quota_limit\":19,\"p_actor_user_id\":\"$MEMBER_ID\"}" "MEMBER cannot designate free ADMIN"
expect_rpc_denied "$OWNER_TOKEN" set_designated_free_admin \
  "{\"p_user_id\":\"$ADMIN_ID\",\"p_quota_limit\":19,\"p_actor_user_id\":\"$MEMBER_ID\"}" "OWNER cannot spoof actor UUID"
expect_rpc_denied "$ANON_TOKEN" owner_list_admin_permission_scopes '{}' "anon cannot execute OWNER list RPC"

psql "$DB_URL" -X -v ON_ERROR_STOP=1 -tAc "select
  (select count(*) from public.owner_work_config where singleton=true and designated_free_admin_id='$ADMIN_ID'::uuid and free_admin_quota=17 and updated_by='$OWNER_ID'::uuid)=1
  and
  (select count(*) from public.work_entitlements where user_id='$ADMIN_ID'::uuid and plan_code='ADMIN_FREE' and status='active' and quota_limit=17)=1" | grep -qx t
echo "PASS: OWNER free-admin changes persisted in Disposable."

psql "$DB_URL" -X -v ON_ERROR_STOP=1 -tAc "select count(*)=0
from pg_class c join pg_namespace n on n.oid=c.relnamespace
where n.nspname in ('public','mwvip_private') and c.relkind='r' and c.relrowsecurity
and c.relname in ('auth_release_control','admin_permission_scopes','admin_profit_ledger','business_audit_events','customer_orders','owner_work_config','payment_events','payment_method_catalog','refund_reserve_ledger','user_roles','wallet_ledger','work_entitlements','worker_assignments','worker_jobs')
and not exists (select 1 from pg_policies p where p.schemaname=n.nspname and p.tablename=c.relname)
and (has_table_privilege('anon',c.oid,'SELECT') or has_table_privilege('anon',c.oid,'INSERT') or has_table_privilege('anon',c.oid,'UPDATE') or has_table_privilege('anon',c.oid,'DELETE')
  or has_table_privilege('authenticated',c.oid,'SELECT') or has_table_privilege('authenticated',c.oid,'INSERT') or has_table_privilege('authenticated',c.oid,'UPDATE') or has_table_privilege('authenticated',c.oid,'DELETE'))" | grep -qx t
echo "PASS: RLS/no-policy tables have no anon/authenticated direct DML grants in Disposable."
echo "PASS: all four SECURITY DEFINER RPCs passed Disposable authorization checks."
