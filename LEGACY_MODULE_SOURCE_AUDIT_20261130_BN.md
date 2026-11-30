# MASTER WORLD VIP — Legacy module source audit (fresh Auth boundary)

**Audit date:** 30 November 2026  
**Target branch:** `clean-rebuild-master-world-vip`  
**Target Supabase ref:** `arjgfuerunsxkonfkord`  
**Old Production ref:** `lztbbrzeuyjkuiyzrsxp` — read-only / do not modify.

## Executive decision

Do **not** copy either legacy module migration directly into the fresh project. Both modules embed the previous project's authorization contract. Rebuild their authorization integration against the fresh `public.user_roles` table and uppercase roles `OWNER`, `ADMIN`, `MEMBER`. No legacy role table, RPC, Auth UUID, login code, policy, or account data may be imported.

## Source candidates inspected

### A. Customer quote / order-intake candidate

- Legacy branch: `feature/customer-quote-workflow`
- Inspected commit: `a31884bd3d2dfbfc181cd86631fbd7a924d87053`
- Migration: `supabase/migrations/20261127140000_customer_quote_workflow.sql`
- Runtime SQL test: `supabase/tests/customer-quote-workflow-runtime.sql`
- Static verifier: `scripts/verify-customer-quote-workflow.py`
- Acceptance guide: `docs/CUSTOMER_QUOTE_WORKFLOW_ACCEPTANCE_TEST_BN.md`

**Reusable business concepts (after rewrite):**
- Customer-owned quote request visibility; cross-customer denial.
- Server-side submission RPC, input validation, rate limiting and concurrency lock.
- Admin review and quote issuance RPCs.
- Append-only event history, immutable submitted scope and issued quote terms.
- Quote acceptance is only consent to proposed terms; it must not itself create a paid order, collect money or assign a member.
- Runtime test scenarios for Customer A/Customer B/Admin, cancellation and tamper denial.

**Blocking legacy coupling:**
- The migration checks `public.app_user_roles` and legacy role values `owner`, `super_admin`, `admin`.
- The Admin UI depends on legacy `get_my_admin_access()`.
- These objects do not belong to the fresh Auth design and must not be copied.
- The old migration also expects pre-existing customer/order, notification and role infrastructure; it is not standalone.

**Decision:** PORT BUSINESS RULES ONLY. Rebuild tables/RPC/policies and Admin authorization using the new `user_roles` model. Do not copy old migration or Admin UI script unchanged.

### B. Admin Auto Work candidate

- Legacy branch: `feature/customer-services-mvp`
- Inspected commit: `e8c6be117809dd8f94578d8d87f5a3b031ec9eb1`
- Migration: `supabase/migrations/20261125100000_admin_auto_work_control_plane.sql`
- Concurrency hardening: `supabase/migrations/20261125130000_admin_auto_work_claim_concurrency_fix.sql`
- Existing no-repeat/static evidence is documented in the legacy branch, but it is not evidence of fresh-project deployment.

**Reusable engineering concepts (after rewrite):**
- Provider registry and explicit provider permission/contract references.
- Five initial module families, queue, audit trail, idempotency, budget cap and bounded attempts.
- Default-disabled modules; worker execution must fail closed until provider approval, budget and deployment are verified.
- Service-role-only worker claim RPC; one-running-job-per-module concurrency control.
- Quota exhaustion and provider outage must pause/queue safely.

**Blocking legacy coupling:**
- Admin authorization reads `public.app_user_roles` with `owner`, `super_admin`, `admin`.
- Owner-only approval also queries the same legacy role table.
- Therefore neither migration is safe to copy as-is. All staff checks must be rewritten against the new role contract; worker credentials and queues must be newly configured.

**Decision:** PORT ARCHITECTURE AND SAFETY REQUIREMENTS ONLY. Rebuild fresh schema and RPCs; keep all modules STOPPED until the new Admin/Owner runtime tests and provider checks pass.

## Fresh Auth source-check milestone

- Expanded static Auth/RBAC source test: run `46423797663`, commit `5f44c39a5e00b4e189ffdc4334bb1a90cf102c37`.
- The test covers private role-table grants/RLS, owner-only profile predicates, JWT-before-role lookup, fixed CORS, no-store, browser privileged-secret boundary and disabled release controls.
- Intermediate test-authoring failures are recorded in `AUTH_ROLE_IMPLEMENTATION_HANDOVER_20261130_BN.md`; the final corrected run passed.
- This is static source validation only. It does not prove fresh Supabase migration, deployed Edge Function, Auth account creation, live login, recovery email, or runtime RLS.

## Fresh-project integration sequence

1. Confirm Supabase connector permission for the exact fresh project; read-only project identity and PostgreSQL version.
2. Review and validate the fresh Auth migration in a disposable database; do not apply it to Production.
3. After approved fresh-project staging setup, deploy role-gate and create three distinct test accounts; verify 3/3 role logins and negative permission tests.
4. Build the Customer Quote Intake module on a separate new migration using the fresh role contract. Add disposable runtime tests for tenant privacy, Admin access, immutable quote events, cancellation and quote/order/payment separation.
5. Build the Admin Auto Work control plane using the fresh role contract. Add concurrency, budget, provider approval, default STOPPED and service-role-only worker tests.
6. Only after each module passes its own static and disposable runtime gates may it be considered for staging integration. Production remains separately gated.

## Explicit non-actions

- No old role/account/Auth data imported.
- No old migration applied to the fresh database.
- No old Production or fresh Supabase database changed by this source audit.
- No payment, wallet balance, member payout, provider call, worker execution or public release performed.
- No claim that live Auth or either business module is complete.
