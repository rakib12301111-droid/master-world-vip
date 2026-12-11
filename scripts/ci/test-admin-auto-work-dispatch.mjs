import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";
import { evaluateAdminAutoWorkPreclaim, claimAdminAutoWorkOnlyWhenReady } from "../../app/shared/admin-auto-work-dispatch.mjs";

const workType = "image_processing";
const candidateJob = { id: "job-1", work_type: workType, status: "queued", budget_cap_bdt: 10 };
const module = { work_type: workType, enabled: true, daily_budget_bdt: 20 };
const provider = {
  status: "active",
  contract_reference: "contract-test",
  approved_by: "owner-test-id",
  approved_at: "2026-12-11T00:00:00.000Z",
};
const env = { IMAGE_PROVIDER_URL: "https://provider.invalid", IMAGE_PROVIDER_API_KEY: "synthetic-only" };
const handlers = { [workType]: async () => ({ ok: true }) };

let claims = 0;
const claimJobForWorkType = async (type) => {
  claims += 1;
  assert.equal(type, workType);
  return { id: "job-claimed", work_type: type };
};

const base = { workerEnabled: true, candidateJob, module, provider, env, handlers };

assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, workerEnabled: false }).reason, "worker_disabled");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, candidateJob: null }).reason, "no_queued_candidate");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, module: { ...module, enabled: false } }).reason, "module_disabled");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, provider: { ...provider, status: "pending" } }).reason, "provider_inactive");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, provider: { status: "active" } }).reason, "provider_not_owner_approved");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, env: {} }).reason, "provider_not_configured");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, handlers: {} }).reason, "handler_not_registered");
assert.equal(evaluateAdminAutoWorkPreclaim({ ...base, module: { ...module, daily_budget_bdt: 0 } }).reason, "budget_not_valid");
assert.equal(claims, 0, "No precondition failure may invoke the claim callback.");

const claimed = await claimAdminAutoWorkOnlyWhenReady({ ...base, claimJobForWorkType });
assert.equal(claimed.claimed, true);
assert.equal(claimed.job.work_type, workType);
assert.equal(typeof claimed.handler, "function");
assert.equal(claims, 1);

const unavailable = await claimAdminAutoWorkOnlyWhenReady({ ...base });
assert.equal(unavailable.reason, "typed_claim_rpc_unavailable");
assert.equal(claims, 1);

const mismatched = await claimAdminAutoWorkOnlyWhenReady({
  ...base,
  claimJobForWorkType: async () => ({ id: "wrong", work_type: "pdf_automation" }),
});
assert.equal(mismatched.reason, "claim_type_mismatch");

const migration = await readFile(
  new URL("../../supabase/migrations/20261211110000_admin_auto_work_typed_claim.sql", import.meta.url),
  "utf8",
);
assert.match(migration, /worker_claim_admin_auto_work_job\(p_work_type text\)/);
assert.match(migration, /where j\.work_type=p_work_type/);
assert.match(migration, /revoke all on function public\.worker_claim_admin_auto_work_job\(\)[\s\S]*?service_role/);
assert.match(migration, /grant execute on function public\.worker_claim_admin_auto_work_job\(text\) to service_role/);

console.log("PASS: disabled, unapproved, unconfigured, unbudgeted, or handler-less jobs never reach claim.");
console.log("PASS: claim callback is invoked only after all pre-claim gates pass.");
console.log("PASS: claim is explicitly scoped to the candidate work_type.");
console.log("PASS: legacy unscoped claim is revoked and disabled in the migration source.");
console.log("PASS: mismatched claim type is rejected before returning a handler.");
