# Handover Update — Order Intake, Admin Review & Full Run Audit

তারিখ: ১ ডিসেম্বর ২০২৬  
Branch: clean-rebuild-master-world-vip  
Project ref: arjgfuerunsxkonfkord  
Validated code commit: 080219beab359553d7611eda16cd1389607169cb
Handover document commit: 6b829512ca265cb1665372e1ea63fa0e54ed6378

## ১. নতুন Order API

Added:
- supabase/functions/customer-order-intake/index.ts
- supabase/functions/admin-order-review/index.ts
- supabase/config.toml entries requiring JWT for both endpoints.

Customer Order Intake:
- Requires a valid Supabase Auth bearer session and verified account email.
- Accepts work_type, description and client-generated request_id only.
- Generates the order code server-side.
- Does not accept a customer-set amount, currency, or work class.
- Saves the order as submitted/unpaid with no quote.
- Uses unique customer_request_id to prevent duplicate order creation on retries.
- Returns only order status fields; does not return customer email.

Admin Order Review:
- Requires a valid Supabase session and a server-side OWNER or ADMIN role mapping.
- Supports quote or reject for orders that are still submitted and unpaid.
- Quote assigns the amount and the work class/currency pair on the server side: BDT => STANDARD_BDT; USD => HIGH_VOLUME_USD.
- A quoted order moves to awaiting_payment; no payment is marked verified and no worker job is created.
- Reject moves the order to rejected.
- Writes audit events for the action.

Schema update:
- customer_orders now supports an unquoted initial order (amount/class/currency remain NULL until OWNER/ADMIN quotes it).
- Added unique customer_request_id for idempotent customer submissions.
- Admin profit guard explicitly rejects profit posting for an order without an approved quote.

## ২. Latest validation results

All following run IDs refer to the new clean rebuild branch.

- Latest Disposable Order/Worker/Wallet Runtime: Run 46624769893 — SUCCESS (same validated code commit; test comment-only commit after the full guard fix).
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624769893
- Previous full runtime/guard validation: Run 46624722466 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624722466
  Confirms migration application in disposable PostgreSQL, RLS/grants, worker claim, heartbeat/submit lifecycle, unquoted/unpaid order exclusion from worker queue, immutable ledgers, idempotency, payment evidence and settlement-only profit guard.

- Migration Preview + Disposable PostgreSQL 17: Run 46624722563 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624722563
  Preview and disposable migration/RLS validation passed. Production apply job was SKIPPED.

- Read-only Production Readiness Diagnostic: Run 46624722523 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624722523
  Target and migration history inspected without writes.

- Auth source + disposable role/RLS checks: Run 46624722792 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624722792

- Deno type-check for Customer Order Intake, Admin Order Review, Worker Claim and Worker Job Action: Run 46624555757 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624555757

- Supabase Config Validation: Run 46624547897 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624547897

## ৩. Failed-run audit

Audited the latest 100 workflow runs visible for this branch at the time of review:
- 77 SUCCESS
- 22 FAILURE
- 1 CANCELLED
- 0 currently in progress

The 22 historical failures group as:
- 13 Customer Order/Worker/Wallet disposable tests. These were iterative failures during SQL delimiter repairs, a PL/pgSQL syntax error near Server, and the missing NULL-safe approved-quote profit guard. The latest corrected disposable run 46624722466 now passes.
- 4 role provisioning failures. At least one inspected run (46603535021) hit Auth HTTP 429 for MEMBER and then stopped on an OWNER role-mapping conflict. This is not evidence that all role accounts are live and accepted. Latest role acceptance/login still requires read-back and mailbox actions.
- 1 Auth Release Guard static test failure caused by a source-regex expectation mismatch; later static guard run 46608452547 passed.
- 1 old Production migration apply workflow failure because the exact owner approval marker was missing; apply step did not run.
- 3 old migration workflow failures because the pending-migration recheck did not match the expected set; apply steps were skipped. This is a safety stop, not a successful Production migration.

Representative historical failures:
- SQL test delimiter issue: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46623139718
- Migration syntax issue: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46623790302
- Unquoted profit guard test: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46624587967
- MEMBER 429 / role mapping conflict: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46603535021
- Old owner-approval gate stop: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46595198873

The latest corrected tests are green; the historical failures remain visible in GitHub history and were not deleted or hidden.

## ৪. Safety state — unchanged

- No new Production migration was applied.
- Migration Preview passed; Production Apply was SKIPPED.
- No real payment provider is connected; no live payment was processed.
- Customer Order Intake/Admin Review and Worker Edge Functions are source-only; not deployed to Supabase.
- No 24/7 worker process/scheduler is running.
- Wallet, Admin Profit and Refund Reserve are schema only; no live balances or payouts.
- OWNER/ADMIN/MEMBER live login and cross-role tests remain pending.
- Login release remains disabled.
- MEMBER invitation remains blocked until Owner configures Custom SMTP privately and confirms test delivery.

## ৫. Next actions

1. Owner configures Custom SMTP in Supabase Authentication settings and confirms a test email delivery. Never paste SMTP password/API key into ChatGPT or GitHub source.
2. Re-run provisioning once after SMTP delivery works; inspect current Auth users and role mappings before any retry to avoid duplicates or role overwrite.
3. Choose the real payment provider and obtain its sandbox account/credentials privately. Provider-specific webhook signature verification must be implemented before any real payment integration.
4. Add transactional database RPCs for order creation/review + audit, payment webhook verification and atomic order funding; then test on disposable PostgreSQL.
5. Deploy Edge Functions only after explicit deployment approval, secrets setup, and live Auth/permission checks.
6. Keep Production Migration Apply and Login Release locked until their independent approval/test gates pass.


---

# Latest continuation update — Multi-provider payments & retry recovery

Date: 2026-12-01
Current branch head at this update: `a7dcaf6d50fdab3dbdc91259ddc8bee01b5f2602`

## OWNER decision: support multiple payment methods

OWNER requested multiple options together, not a single exclusive provider:
- SSLCOMMERZ
- bKash Merchant
- Nagad Merchant
- Trust Wallet / crypto wallet flow
- Bank transfer with manual reconciliation
- Future international gateways through the same adapter design, subject to merchant eligibility and sandbox verification.

New documentation:
- `docs/PAYMENT_PROVIDER_ROADMAP_BN.md`
- All provider-specific credentials stay in Supabase Edge Function Secrets; none are stored in source or the provider catalog.
- Trust Wallet is treated as a non-custodial wallet connection / on-chain payment route, not as a card/MFS gateway. Exact chain and token remain unselected. No seed phrase/private key will ever be requested.
- Crypto payment evidence and conversion to BDT/USD require a separate chain-specific verification/reconciliation implementation; this is not yet built.

## Multi-provider registry source

Updated source migration:
- `supabase/migrations/20261201120000_customer_order_worker_wallet.sql`
- Added server-only `public.payment_method_catalog`.
- Seeded SSLCOMMERZ, bKash Merchant, Nagad Merchant, Trust Wallet, and Bank Transfer.
- No credentials are stored in the catalog.
- All methods are disabled by default and the database constraint prevents enabling a method unless status is `production_approved`.
- Browser roles cannot read/write this catalog; service_role only.
- Disposable runtime test now checks all seeded methods remain disabled and catalog grants are correct.

## Payment core source

- Provider-neutral `mwvip_private.verify_and_record_payment(...)` records verified evidence and funds an approved order atomically.
- Exact duplicate callback is idempotent.
- Conflicting provider event/transaction evidence is rejected.
- Exact approved amount and currency must match.
- RPC is service_role-only.
- This does NOT yet implement SSLCOMMERZ/bKash/Nagad-specific signature/query adapters, Trust Wallet on-chain confirmation, or live payment collection.

## Worker recovery

- Added bounded `mwvip_private.recover_expired_worker_jobs(integer)`, service_role-only.
- Added OWNER/ADMIN-authenticated `supabase/functions/worker-recover-expired/index.ts`.
- Retries expired leases with remaining attempts; moves exhausted jobs to failed/disputed with audit event.
- This endpoint is manual recovery only. No recurring scheduler/24-7 worker service is configured.
- Deno typecheck includes the new recovery endpoint.

## Latest verified runs

- Runtime security suite including retry/exhaustion, expired lease recovery, atomic payment funding/idempotency, quote matching, disabled multi-provider catalog and ledger guards: Run 46626670831 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626670831
- Deno typecheck including worker-recover-expired: Run 46626731481 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626731481
- Migration dry-run + Disposable PostgreSQL 17/RLS validation: Run 46626641158 — SUCCESS; Production Apply — SKIPPED.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626641158
- Read-only production readiness diagnostic: Run 46626641247 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626641247
- Auth security source checks: Run 46626671011 — SUCCESS.
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626671011

## Re-audit of latest 100 visible workflow runs

The latest 100 visible runs on this branch now show:
- 82 SUCCESS
- 17 FAILURE
- 1 CANCELLED
- 0 IN_PROGRESS

All 17 failures were inspected at the failed-job/step level:
- 4 were worker retry fixture assertions during iterative test development. The retry fixture was corrected; the complete current runtime suite now passes in Run 46626670831.
- 1 was Supabase CLI setup failing to resolve the latest release because GitHub API rate limit was exceeded. The migration preview workflow was pinned to stable Supabase CLI v3; preview + disposable validation now pass in Run 46626641158.
- The remaining 12 were earlier disposable SQL/test iterations: SQL delimiter/dollar-quote parsing, a PL/pgSQL syntax error, and profit guard/test expectation mismatches. Later corrected full runtime tests pass in Run 46626670831.
- Historical failed run records are not deleted or relabelled. Current green runs are the evidence that the corrected source passes.
- These 17 are the failures in the latest-100 view at this update; the GitHub repository may contain older workflow history beyond that window.

Representative failures and corrected runs:
- Retry fixture failures: 46625541254, 46625569731, 46625706429, 46625753464.
- CLI API rate limit: 46625489715; corrected preview: 46626641158.
- Profit guard assertion: 46624587967; corrected runtime: 46626670831.
- PL/pgSQL syntax: 46623790302; corrected runtime: 46626670831.
- Latest retry/recovery/payment runtime: 46626670831.

## Safety and live-operation status — unchanged

- Production migration apply remains SKIPPED; no new Production migration applied.
- Payment provider catalog and RPC are source migration only, not deployed to Supabase.
- Every payment method remains disabled.
- No live payment was collected or verified.
- No member earning/payout or Admin profit was posted from real transactions.
- Edge Functions remain source-only; not deployed.
- Worker recovery endpoint is not deployed; no recurring scheduler/24-7 worker is running.
- OWNER/ADMIN/MEMBER live login and cross-role acceptance tests remain pending.
- Login release remains disabled.
- Custom SMTP remains a user-side Dashboard setup task; MEMBER invitation has not been confirmed.

## Next steps

1. Owner configures Custom SMTP privately in Supabase and confirms provider test email; then perform one controlled MEMBER invite attempt and read back Auth/role mapping.
2. Create SSLCOMMERZ, bKash Merchant and Nagad Merchant sandbox accounts. Configure their secrets privately in Supabase only after provider-specific adapters are implemented.
3. Choose Trust Wallet chain/network and exact token; do not send recovery phrase/private key.
4. Implement each provider's server-side payment initiation, signature/checksum validation, provider transaction query, refund/reversal handling and sandbox tests.
5. Implement crypto invoice quote + chain/token/contract confirmation/finality checks separately from BDT/USD payment events.
6. Deploy only after explicit approval, secrets, live Auth/permission tests, monitoring and rollback gates.
