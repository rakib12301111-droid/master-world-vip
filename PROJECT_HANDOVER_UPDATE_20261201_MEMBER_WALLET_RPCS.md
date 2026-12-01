# MASTER WORLD VIP — Member Wallet RPC implementation update

Date: 1 December 2026
Branch: `feat/member-wallet-atomic-rpcs-20261201`
Base: `clean-rebuild-master-world-vip`
Starting source: Worker Recovery PR #43 head `c23c314def1436804a9ff700055db6dfdcaca7af`

## What changed in this branch

1. Added `supabase/migrations/20261201150000_member_wallet_atomic_transactions.sql`.
   - `mwvip_private.post_member_wallet_transaction(...)` is a service-role-only, security-definer RPC.
   - Supports task reward credit, refund credit, payout hold (wallet debit), and payout hold release (wallet credit).
   - Uses a transaction-scoped advisory lock per member/currency to serialize balance-changing operations.
   - Uses an idempotency key and returns the existing row only for an exact replay; conflicting reuse fails closed.
   - Prevents payout holds exceeding available ledger balance.
   - Prevents payout release exceeding the matching payout's remaining held amount.
   - `mwvip_private.get_member_wallet_balances(uuid)` returns BDT and USD ledger balances.
   - anon/authenticated cannot execute either RPC; service_role only.
   - These RPCs do not invoke a payment provider or send a payout.

2. Extended `supabase/tests/customer-order-worker-wallet-runtime.sql`.
   - Checks RPC execute grants.
   - Tests reward credit, exact duplicate replay, payout hold debit, insufficient-balance rejection, partial hold release, over-release rejection, refund credit, BDT/USD balance read and conflicting idempotency-key rejection.
   - Tests run only against the disposable PostgreSQL service in GitHub Actions.

3. Updated `.github/workflows/customer-order-worker-wallet-disposable.yml`.
   - Adds this feature branch as a test trigger.
   - Applies the base customer-order/ledger migration followed by the new wallet RPC migration to disposable PostgreSQL before running tests.
   - No Supabase project URL, live DB secret, or payment provider is used.

## Important boundaries / not yet complete

- This is source code committed to a feature branch; CI runtime test result is pending until GitHub Actions completes.
- No Staging migration has been applied and no live Staging RPC has been inspected because Supabase project access is currently denied/empty in the connector.
- No Edge Function/API wrapper has yet been added to authenticate a member session, verify the business source event, and invoke these service-role-only RPCs. Until that wrapper exists and is tested, the RPCs are not a complete user-facing Wallet feature.
- Provider-specific SSLCOMMERZ, bKash Merchant and Nagad Merchant sandbox adapters remain unimplemented. Merchant sandbox credentials and current API documentation are prerequisites.
- Trust Wallet network/token remains unselected and disabled.
- MEMBER invitation HTTP 429, MEMBER acceptance/password setup, and live OWNER/ADMIN/MEMBER positive/negative permission tests remain pending.
- Worker Recovery PR #43 remains separate; no Staging deploy and no five-minute schedule activation occurred.
- No production migration, real payment, real payout, paid provider setup, or secret change was performed.

## Safe next steps

1. Wait for and inspect the disposable PostgreSQL workflow result on this branch; fix any failure before proceeding.
2. Add and test the authenticated Edge Function/API wrapper for member wallet operations; enforce verified order/reward/refund source rules before calling the RPC.
3. Re-authorize Supabase and inspect the exact Staging project/schema/migration history read-only.
4. After separate approval, apply the reviewed wallet migration to Staging only and run live non-monetary acceptance tests.
5. Implement provider adapters only after sandbox credentials/API packs are supplied; keep all payment methods disabled until sandbox verification and explicit release approval.
6. Resolve SMTP/rate-limit, send the missing MEMBER invitation once, and run the three-role live tests.

Production changes and real transfers require separate explicit approval.
