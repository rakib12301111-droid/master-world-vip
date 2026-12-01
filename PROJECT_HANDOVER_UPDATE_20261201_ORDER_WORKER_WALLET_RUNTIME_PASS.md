# Handover Update — Order / Worker / Wallet Schema Runtime PASS

তারিখ: ১ ডিসেম্বর ২০২৬  
Branch: clean-rebuild-master-world-vip  
Target project ref: arjgfuerunsxkonfkord

## ১. নতুন Database Schema

Added:
- supabase/migrations/20261201120000_customer_order_worker_wallet.sql
- supabase/tests/customer-order-worker-wallet-runtime.sql
- .github/workflows/customer-order-worker-wallet-disposable.yml

Schema includes:
- customer_orders: real order record, currency, work class, order/payment lifecycle.
- payment_events: provider event evidence, signature status, provider/event uniqueness and idempotency.
- worker_jobs and worker_assignments: assigned queue, attempts, lease and atomic claim.
- wallet_ledger: member wallet/refund payable entries, immutable and idempotent.
- admin_profit_ledger: settled-income-only profit, unique per order/currency, commission class enforcement.
- refund_reserve_ledger: separate refund liability.
- business_audit_events: append-only audit trail.
- mwvip_private: service-role-only RPC functions.

Security:
- All 8 operational tables have RLS enabled and forced.
- anon/authenticated have no direct table privileges.
- service_role has server-only table access.
- Worker claim RPC is in mwvip_private and executable only by service_role.
- Payment evidence, wallet, profit, refund reserve and audit records reject UPDATE/DELETE.
- Commission rules are database constrained: STANDARD_BDT = 20%; HIGH_VOLUME_USD = 35%.
- Admin profit insert is rejected until the source customer order and payment are both settled.

## ২. Disposable PostgreSQL Runtime Test — PASS

- Workflow: .github/workflows/customer-order-worker-wallet-disposable.yml
- Initial schema-only Run ID: 46623382658 — completed / success.
- Updated worker lifecycle Runtime Run ID: 46623907321 — completed / success.
- Latest Runtime URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46623907321
- PostgreSQL 17 disposable service only.
- Supabase CLI generated the migration scaffold filename; reviewed migration SQL applied only to the disposable database.
- Runtime tests passed:
  - RLS enabled/forced and browser-role grants denied.
  - private schema/RPC restricted to service_role.
  - funded/verified assigned worker job claim returns task instructions without customer email/PII.
  - heartbeat renews the lease; active lease prevents duplicate claim.
  - worker submit completes the job and moves the customer order to submitted_for_review (not paid/settled).
  - immutable wallet ledger and unique idempotency key.
  - unverified payment cannot be marked verified.
  - BDT 20% / USD high-volume 35% commission mapping constraints.
  - Admin profit rejected before order settlement; valid settled BDT/USD postings accepted.
- No Production URL, secret, live customer data or payment provider used.

## ৩. Worker Edge Function — Type Check PASS

Added:
- supabase/functions/worker-claim/index.ts
- supabase/functions/worker-job-action/index.ts
- supabase/config.toml exposes mwvip_private schema; schema grants remain service_role-only.
- .github/workflows/worker-claim-edge-check.yml

Type-check run:
- Earlier claim-only type-check Run ID: 46623240690 — completed / success.
- Latest two-function Deno type-check Run ID: 46623790294 — completed / success.
- Latest URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46623790294
- The claim endpoint validates the caller's Supabase JWT, checks server-side MEMBER role, validates lease duration and invokes the atomic assigned-job claim RPC.
- The job-action endpoint supports lease-checked heartbeat, submit-for-review and retry/fail actions. It uses the verified session UUID, not a caller-supplied worker identity.
- Both Edge Function sources are committed and Deno type-checked; neither has been deployed to Supabase or live-invoked.

## ৪. Production migration safety — no apply

At commit 4cb10523e2dc9c58c2c292edc42b87f49b3254e5:
- Disposable migration/RLS validation: PASS.
- Target-guarded migration dry-run: PASS; preview only (Run ID 46623907312).
- Production apply job: SKIPPED.
- Read-only live schema/migration-history diagnostic: PASS; no database writes (Run ID 46623907523).
- Auth source and disposable security checks: PASS (Run ID 46623907512).
- No new Production migration has been applied. The existing two foundation migrations remain the only applied migrations in this rebuild.

The new order/worker/wallet migration remains pending and must not be applied without a fresh explicit approval plus current backup/restore and migration gates.

## ৫. SMTP / MEMBER invitation

Added:
- docs/SUPABASE_CUSTOM_SMTP_MEMBER_INVITE_RECOVERY_BN.md

The Supabase built-in Auth sender has a low project-wide email limit and sends only to pre-authorized organization team addresses. Custom SMTP must be configured privately by the Owner. Do not put SMTP password/API key in chat or source code.

Still pending:
- Custom SMTP configured and provider delivery tested.
- Re-run role provisioning once after SMTP works; existing OWNER/ADMIN accounts are reused and only missing MEMBER invitation should be attempted.
- MEMBER Auth account/mapping read-back PASS.
- Three mailbox owners accept invitations and set their own passwords.
- Live OWNER/ADMIN/MEMBER login and cross-role negative permission tests.

## ৬. Still not live / not claimed complete

- Customer order creation/review API is not deployed.
- Payment-provider webhook/signature verification and real payment are not implemented or connected.
- Worker claim Edge Function is not deployed; no always-on worker process/scheduler or real task executor is running.
- Wallet/profit/refund ledger is schema only; no live balance/payout/payment is connected.
- Login release remains disabled.
- No fake customer orders, tasks, payments or earnings were generated.

## ৭. Next safe actions

1. Add customer order intake/admin review endpoints and payment-provider adapter only after provider selection and sandbox details.
2. Add order state-transition and assignment guards plus worker fail/retry and lease-expiry runtime tests.
3. Owner configures Custom SMTP in Supabase Dashboard, privately; then rerun MEMBER provisioning once.
4. Deploy Edge Functions and start a real worker process only after new explicit deployment approval, configured secrets, real Auth tests and monitoring/kill-switch gates.
5. Continue to keep Production apply and login release disabled until their separate gates pass.
