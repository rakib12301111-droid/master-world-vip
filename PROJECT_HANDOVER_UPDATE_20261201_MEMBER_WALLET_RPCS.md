# MASTER WORLD VIP — Member Wallet RPC implementation update

Date: 1 December 2026
Branch: `feat/member-wallet-atomic-rpcs-clean-20261201`
Base: `clean-rebuild-master-world-vip`
Starting base commit: `de4adff1f92f2a890f955375e719210b9f1268b3`

## Source changes in this PR

1. Added `supabase/migrations/20261201150000_member_wallet_atomic_transactions.sql`.
   - `mwvip_private.post_member_wallet_transaction(...)`: service-role-only, security-definer transaction RPC.
   - Supports task reward credit, refund credit, payout hold (wallet debit), and release of the matching payout hold.
   - Uses a transaction-scoped advisory lock per member/currency to serialize balance-changing operations.
   - Exact idempotent replay returns the original entry; conflicting reuse of the idempotency key fails closed.
   - Payout holds cannot exceed the available ledger balance.
   - Payout releases cannot exceed the remaining hold for the same payout source.
   - `mwvip_private.get_member_wallet_balances(uuid)` returns BDT and USD ledger balances.
   - anon/authenticated cannot execute these RPCs; service_role only.
   - RPCs do not contact a payment provider or send a payout.

2. Extended `supabase/tests/customer-order-worker-wallet-runtime.sql`.
   - Tests grants, task reward credit, duplicate replay, payout hold debit, insufficient-balance rejection, partial hold release, over-release rejection, refund credit, BDT/USD balance read and conflicting idempotency-key rejection.

3. Updated `.github/workflows/customer-order-worker-wallet-disposable.yml`.
   - Runs for this feature branch.
   - Applies the base customer-order/ledger migration, then the new wallet RPC migration, to disposable PostgreSQL 17 only.
   - No Supabase project URL, live DB secret, or payment provider is used.

## Validation and remaining boundaries

- CI disposable PostgreSQL workflow is configured; result is pending until GitHub Actions finishes.
- No local PostgreSQL client was available in this session; no local runtime test is claimed.
- No Staging migration has been applied. Supabase project access remains unavailable in the connected account.
- No authenticated Edge Function/API wrapper has been implemented yet to validate the member session and source business event before invoking these service-role-only RPCs. Until that wrapper exists and passes tests, the Member Wallet is not a complete user-facing feature.
- Provider-specific SSLCOMMERZ, bKash Merchant and Nagad Merchant sandbox adapters remain unimplemented. Merchant sandbox credentials and current API documentation are prerequisites.
- Trust Wallet network/token remains unselected and disabled.
- MEMBER invitation HTTP 429, acceptance/password setup and live OWNER/ADMIN/MEMBER positive/negative permission tests remain pending.
- Worker Recovery PR #43 remains separate; no Staging deploy and no five-minute scheduler activation occurred.
- No Production migration, real payment, real payout, paid provider setup, or secret change was performed.

## Safe next steps

1. Inspect the disposable PostgreSQL workflow result; fix all failures before proceeding.
2. Add and test the authenticated Edge Function/API wrapper and business-source verification for wallet operations.
3. Re-authorize Supabase; read-only verify exact Staging project, migration history, tables and RPCs.
4. After separate approval, apply the reviewed wallet migration to Staging only and run non-monetary acceptance tests.
5. Implement provider adapters only after sandbox credentials/API packs are supplied; keep payment methods disabled until sandbox verification and explicit release approval.
6. Resolve SMTP/rate-limit, send the missing MEMBER invitation once, and run the three-role live tests.

Production changes and real transfers require separate explicit approval.
