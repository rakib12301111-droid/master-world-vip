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
