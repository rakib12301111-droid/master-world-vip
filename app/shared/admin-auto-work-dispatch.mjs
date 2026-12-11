import { evaluateProviderReadiness } from "./worker-provider-readiness.mjs";

/**
 * Evaluates every non-secret precondition before a worker may claim an Admin Auto Work job.
 * candidateJob must be a read-only queue peek; claimJobForWorkType must call the typed,
 * atomic database RPC. No claim or provider request occurs in this gate.
 */
export function evaluateAdminAutoWorkPreclaim({
  workerEnabled,
  candidateJob,
  module,
  provider,
  env,
  handlers,
}) {
  if (workerEnabled !== true) return { ready: false, reason: "worker_disabled" };
  if (!candidateJob || candidateJob.status !== "queued") {
    return { ready: false, reason: "no_queued_candidate" };
  }
  const workType = candidateJob.work_type;
  if (!module || module.work_type !== workType) {
    return { ready: false, reason: "module_mismatch" };
  }
  if (module.enabled !== true) return { ready: false, reason: "module_disabled" };
  if (!provider || provider.status !== "active") {
    return { ready: false, reason: "provider_inactive" };
  }
  if (
    typeof provider.contract_reference !== "string" ||
    !provider.contract_reference.trim() ||
    typeof provider.approved_by !== "string" ||
    !provider.approved_by.trim() ||
    typeof provider.approved_at !== "string" ||
    !provider.approved_at.trim()
  ) {
    return { ready: false, reason: "provider_not_owner_approved" };
  }

  const moduleBudget = Number(module.daily_budget_bdt);
  const jobBudget = Number(candidateJob.budget_cap_bdt);
  if (!Number.isFinite(moduleBudget) || moduleBudget <= 0 ||
      !Number.isFinite(jobBudget) || jobBudget <= 0 || jobBudget > moduleBudget) {
    return { ready: false, reason: "budget_not_valid" };
  }

  const providerReadiness = evaluateProviderReadiness({
    workerEnabled: true,
    moduleEnabled: true,
    workType,
    env,
  });
  if (!providerReadiness.ready) return providerReadiness;

  if (!handlers || typeof handlers[workType] !== "function") {
    return { ready: false, reason: "handler_not_registered" };
  }

  return { ready: true, reason: "ready_to_claim", workType };
}

/**
 * Calls the type-scoped claim callback only after all gates pass.
 * The callback must map to worker_claim_admin_auto_work_job(p_work_type).
 */
export async function claimAdminAutoWorkOnlyWhenReady(input) {
  const gate = evaluateAdminAutoWorkPreclaim(input);
  if (!gate.ready) return { claimed: false, reason: gate.reason };

  if (typeof input.claimJobForWorkType !== "function") {
    return { claimed: false, reason: "typed_claim_rpc_unavailable" };
  }

  const job = await input.claimJobForWorkType(gate.workType);
  if (!job) return { claimed: false, reason: "no_job_claimed" };
  if (job.work_type !== gate.workType) {
    return { claimed: false, reason: "claim_type_mismatch" };
  }

  return {
    claimed: true,
    workType: gate.workType,
    job,
    handler: input.handlers[gate.workType],
  };
}
