#!/usr/bin/env bash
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
call() {
  local token="$1" fn="$2" body="$3"
  curl -sS -o "$tmp/out.json" -w '%{http_code}' -X POST "$API_URL/functions/v1/$fn" \
    -H "apikey: $ANON_KEY" -H "Authorization: Bearer $token" \
    -H "Content-Type: application/json" --data "$body"
}
expect_status() {
  local want="$1" token="$2" fn="$3" body="$4" label="$5" got
  got="$(call "$token" "$fn" "$body")"
  if [[ "$got" != "$want" ]]; then echo "FAIL $label HTTP=$got"; cat "$tmp/out.json"; exit 1; fi
  echo "PASS $label HTTP=$got"
}
expect_json() {
  local token="$1" fn="$2" body="$3" filter="$4" label="$5" got
  got="$(call "$token" "$fn" "$body")"
  if [[ "$got" != 200 ]] || ! jq -e "$filter" "$tmp/out.json" >/dev/null; then
    echo "FAIL $label HTTP=$got"; cat "$tmp/out.json"; exit 1
  fi
  echo "PASS $label HTTP=$got"
}

OWNER_ID="$(create_user owner-ci@example.test)"
ADMIN_ID="$(create_user admin-ci@example.test)"
MEMBER_ID="$(create_user member-ci@example.test)"
MEMBER2_ID="$(create_user member2-ci@example.test)"
UNMAPPED_ID="$(create_user unmapped-ci@example.test)"
OWNER_TOKEN="$(sign_in owner-ci@example.test)"
ADMIN_TOKEN="$(sign_in admin-ci@example.test)"
MEMBER_TOKEN="$(sign_in member-ci@example.test)"
MEMBER2_TOKEN="$(sign_in member2-ci@example.test)"
UNMAPPED_TOKEN="$(sign_in unmapped-ci@example.test)"

expect_release_status() {
  local want="$1" got_code
  got_code="$(curl -sS -o "$tmp/release-status.json" -w '%{http_code}' "$API_URL/functions/v1/auth-release-status" -H "apikey: $ANON_KEY")"
  if [[ "$got_code" != "200" ]] || [[ "$(jq -r '.authReleaseEnabled' "$tmp/release-status.json")" != "$want" ]]; then
    echo "FAIL release status expected=$want HTTP=$got_code"; cat "$tmp/release-status.json"; exit 1
  fi
  echo "PASS shared Login Release status=$want"
}

expect_release_status false
expect_status 423 "$OWNER_TOKEN" role-gate '{}' "OWNER blocked while Login Release OFF"
expect_status 423 "$ADMIN_TOKEN" role-gate '{}' "ADMIN blocked while Login Release OFF"
expect_status 423 "$MEMBER_TOKEN" role-gate '{}' "MEMBER blocked while Login Release OFF"
expect_status 423 "$OWNER_TOKEN" owner-admin-permissions '{}' "OWNER permission API blocked while Login Release OFF"
expect_status 423 "$ADMIN_TOKEN" admin-order-review '{}' "ADMIN order API blocked while Login Release OFF"
expect_status 423 "$MEMBER_TOKEN" work-access-gate '{}' "MEMBER work API blocked while Login Release OFF"
expect_status 423 "$MEMBER_TOKEN" worker-claim '{"lease_seconds":300}' "MEMBER worker claim blocked while Login Release OFF"
expect_status 423 "$MEMBER_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000001","action":"heartbeat","lease_seconds":300}' "MEMBER worker action blocked while Login Release OFF"
expect_status 423 "$MEMBER_TOKEN" customer-order-intake '{"request_id":"41000000-0000-4000-8000-000000000001","work_type":"document-processing","description":"Valid disposable request description for release gate."}' "Customer order intake blocked while Login Release OFF"
# Simulate an unavailable release-control RPC in this disposable local database.
# Every protected route must fail closed with HTTP 503, then restore the grant.
psql "$DB_URL" -X -v ON_ERROR_STOP=1 -c "revoke execute on function public.get_auth_release_enabled() from service_role;"
expect_status 503 "$OWNER_TOKEN" role-gate '{}' "OWNER denied when release-control RPC unavailable"
expect_status 503 "$OWNER_TOKEN" owner-admin-permissions '{}' "OWNER permissions denied when release-control RPC unavailable"
expect_status 503 "$ADMIN_TOKEN" admin-order-review '{}' "ADMIN orders denied when release-control RPC unavailable"
expect_status 503 "$MEMBER_TOKEN" work-access-gate '{}' "MEMBER work denied when release-control RPC unavailable"
expect_status 503 "$MEMBER_TOKEN" worker-claim '{"lease_seconds":300}' "MEMBER claim denied when release-control RPC unavailable"
expect_status 503 "$MEMBER_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000001","action":"heartbeat","lease_seconds":300}' "MEMBER job action denied when release-control RPC unavailable"
expect_status 503 "$MEMBER_TOKEN" customer-order-intake '{"request_id":"41000000-0000-4000-8000-000000000001","work_type":"document-processing","description":"Valid disposable request description for release gate."}' "Customer order intake denied when release-control RPC unavailable"
psql "$DB_URL" -X -v ON_ERROR_STOP=1 -c "grant execute on function public.get_auth_release_enabled() to service_role;"
psql "$DB_URL" -X -v ON_ERROR_STOP=1 -c "update mwvip_private.auth_release_control set auth_release_enabled=true, updated_at=now() where singleton=true;"
expect_release_status true

psql "$DB_URL" -X -v ON_ERROR_STOP=1 -v owner_id="$OWNER_ID" -v admin_id="$ADMIN_ID" \
  -v member_id="$MEMBER_ID" -v member2_id="$MEMBER2_ID" <<'SQL'
insert into public.user_roles(user_id,role) values
  (:'owner_id'::uuid,'OWNER'),(:'admin_id'::uuid,'ADMIN'),
  (:'member_id'::uuid,'MEMBER'),(:'member2_id'::uuid,'MEMBER');
insert into public.work_entitlements(user_id,plan_code,status,starts_at,quota_limit,payment_reference,payment_verified_at) values
  (:'member_id'::uuid,'PAID','active',now()-interval '1 minute',10,'ci-local-entitlement-001',now()),
  (:'member2_id'::uuid,'PAID','active',now()-interval '1 minute',10,'ci-local-entitlement-002',now());
insert into public.customer_orders(id,order_code,work_type,work_class,description,currency,customer_amount,status,payment_status,assigned_member_id) values
 ('21000000-0000-4000-8000-000000000001','CI-WORK-001','document-processing','STANDARD_BDT','Disposable local worker integration task one.','BDT',100,'funded','verified',:'member_id'::uuid),
 ('21000000-0000-4000-8000-000000000002','CI-WORK-002','document-processing','STANDARD_BDT','Disposable local worker integration task two.','BDT',100,'funded','verified',:'member_id'::uuid);
insert into public.worker_jobs(id,order_id,assigned_member_id,status,max_attempts,priority) values
 ('31000000-0000-4000-8000-000000000001','21000000-0000-4000-8000-000000000001',:'member_id'::uuid,'queued',2,100),
 ('31000000-0000-4000-8000-000000000002','21000000-0000-4000-8000-000000000002',:'member_id'::uuid,'queued',2,50);
SQL

expect_json "$OWNER_TOKEN" role-gate '{}' '.role=="OWNER" and .permission_scopes==["*"]' "OWNER JWT and governance scope"
expect_json "$ADMIN_TOKEN" role-gate '{}' '.role=="ADMIN" and (.permission_scopes|length==0)' "ADMIN JWT has no default permissions"
expect_json "$MEMBER_TOKEN" role-gate '{}' '.role=="MEMBER"' "MEMBER JWT role mapping"
expect_status 403 "$UNMAPPED_TOKEN" role-gate '{}' "unmapped authenticated user denied"
expect_status 401 invalid-ci-token role-gate '{}' "invalid JWT denied"
expect_status 403 "$OWNER_TOKEN" worker-claim '{"lease_seconds":300}' "OWNER cannot claim MEMBER work"
expect_status 403 "$ADMIN_TOKEN" worker-claim '{"lease_seconds":300}' "ADMIN cannot claim MEMBER work"
expect_json "$MEMBER_TOKEN" work-access-gate '{}' '.allowed==true and .role=="MEMBER" and .plan_code=="PAID"' "MEMBER paid entitlement preflight"

expect_json "$MEMBER_TOKEN" worker-claim '{"lease_seconds":300}' '.claimed==true and .job.job_id=="31000000-0000-4000-8000-000000000001"' "MEMBER claims assigned job"
expect_status 409 "$MEMBER2_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000001","action":"submit","result_summary":"cross-member attempt"}' "cross-member mutation denied"
expect_json "$MEMBER_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000001","action":"heartbeat","lease_seconds":300}' '.success==true and .job_status=="running"' "MEMBER heartbeat"
expect_json "$MEMBER_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000001","action":"submit","result_summary":"Local authenticated task completed for review."}' '.success==true and .job_status=="completed" and .order_status=="submitted_for_review"' "MEMBER submit"

expect_json "$MEMBER_TOKEN" worker-claim '{"lease_seconds":300}' '.claimed==true and .job.job_id=="31000000-0000-4000-8000-000000000002"' "MEMBER claims second job"
expect_json "$MEMBER_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000002","action":"fail","error_code":"CI_RETRY_TEST"}' '.success==true and .job_status=="retry"' "failure schedules retry"
psql "$DB_URL" -X -v ON_ERROR_STOP=1 -c "update public.worker_jobs set available_at=now() where id='31000000-0000-4000-8000-000000000002';"
expect_json "$MEMBER_TOKEN" worker-claim '{"lease_seconds":300}' '.claimed==true and .job.job_id=="31000000-0000-4000-8000-000000000002" and .job.attempt_count==2' "MEMBER reclaims retry"
expect_json "$MEMBER_TOKEN" worker-job-action '{"job_id":"31000000-0000-4000-8000-000000000002","action":"fail","error_code":"CI_RETRY_EXHAUSTED"}' '.success==true and .job_status=="failed"' "retry exhaustion marks job failed"

psql "$DB_URL" -X -v ON_ERROR_STOP=1 -c "update mwvip_private.auth_release_control set auth_release_enabled=false, updated_at=now() where singleton=true;"
expect_release_status false
expect_status 423 "$OWNER_TOKEN" role-gate '{}' "OWNER blocked again after Login Release OFF"
echo "PASS: GoTrue-issued local Auth JWTs and local Edge Function lifecycle integration."
echo "PASS: test users, entitlements, orders and jobs are disposable local fixtures only."
