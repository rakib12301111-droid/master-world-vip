# Admin Auto Work — pre-claim readiness and typed claim

## Scope and status

This change adds a tested orchestration contract and an unapplied SQL proposal for a type-scoped claim RPC. It is not a deployed worker, a registered production handler, a scheduler, a provider connection, or Production acceptance.

## Required order

1. Scheduler invokes a trusted server-side worker with service-role authorization.
2. Worker checks the global `ADMIN_AUTO_WORK_ENABLED` switch (must be explicitly true).
3. Worker performs a read-only peek at the next queued candidate.
4. Worker verifies the candidate's module is enabled and budget is positive and sufficient.
5. Worker verifies provider status is active and Owner approval metadata plus contract reference exist.
6. Worker verifies the module's server-only provider URL and API key are present.
7. Worker verifies a real, reviewed handler is registered for the candidate work type.
8. Only then may it call `worker_claim_admin_auto_work_job(p_work_type)`.
9. The typed SQL RPC independently filters by `p_work_type`, applies existing budget/attempt/concurrency checks and uses `FOR UPDATE SKIP LOCKED`.
10. The current Admin Auto Work schema does not yet implement worker identity, lease token, lease expiry, heartbeat, or expired-lease recovery. These must be added and tested before any real worker is allowed to claim. Once available, the worker must execute with lease heartbeat, timeout, bounded output, idempotency and cost checks; finish must verify the worker identity and lease token.

## Fail-closed behavior

- Any missing flag, candidate, module, approved provider metadata, provider secret, budget, or handler blocks claim.
- The legacy no-argument claim RPC is replaced by an exception and revoked from all roles in the SQL proposal.
- The typed RPC is service-role-only.
- The readiness/orchestration module is side-effect-free until the final typed claim callback.
- No credential values are returned or logged.
- No fake/no-op handler is included.

## Current blockers

- No production handler is registered.
- No five-module provider credentials or live provider contracts have been configured by this change.
- The scheduler and Edge Function caller are not deployed or enabled.
- This SQL proposal is stored outside the Supabase migrations directory and has not been applied to any project. It is intentionally excluded from production migration workflows until the target project, backup/restore gates, and Owner approval are separately verified.
- Production Runtime and Login Release remain OFF.

## Verification boundary

`node scripts/ci/test-admin-auto-work-dispatch.mjs` uses synthetic fixtures and a mocked typed-claim callback. It validates ordering and fail-closed behavior, not database execution, provider reachability, live scheduler behavior, or Production readiness.
