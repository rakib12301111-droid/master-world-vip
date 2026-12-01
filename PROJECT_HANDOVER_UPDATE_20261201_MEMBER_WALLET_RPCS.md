# MASTER WORLD VIP — Member Wallet RPC implementation update

Date: 1 December 2026
Branch: `feat/member-wallet-atomic-rpcs-clean-20261201`
Base: `clean-rebuild-master-world-vip`
Starting base commit: `de4adff1f92f2a890f955375e719210b9f1268b3`
Current tested commit: `dc18f66c951e8b31a8337fcdcc80daabbbd9dbf1`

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

- PASS: GitHub Actions disposable PostgreSQL 17 workflow run `46633485586`, job `142593821340`, on the exact tested commit `dc18f66c951e8b31a8337fcdcc80daabbbd9dbf1`. Both migrations applied and the runtime SQL tests returned the explicit PASS result for grants, worker/payment baseline and wallet reward/refund/hold/release/idempotency/overdraft cases.
- Test evidence: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46633485586
- This is an isolated disposable-database test only; it does not prove the live Staging schema is compatible.
- Supabase connector currently returns an empty project list for both the MASTER WORLD VIP and Primary account links. No Staging migration has been applied or verified.
- No authenticated Edge Function/API wrapper has been implemented yet to validate the member session and source business event before invoking these service-role-only RPCs. Until that wrapper exists and passes tests, the Member Wallet is not a complete user-facing feature.
- Provider-specific SSLCOMMERZ, bKash Merchant and Nagad Merchant sandbox adapters remain unimplemented. Merchant sandbox credentials and current API documentation are prerequisites.
- Trust Wallet network/token remains unselected and disabled.
- MEMBER invitation HTTP 429, acceptance/password setup and live OWNER/ADMIN/MEMBER positive/negative permission tests remain pending.
- Worker Recovery PR #43 remains separate; no Staging deploy and no five-minute scheduler activation occurred.
- No Production migration, real payment, real payout, paid provider setup, or secret change was performed.

## Safe next steps

1. Add and test the authenticated Edge Function/API wrapper and business-source verification for wallet operations. The source schema does not yet contain an approved member reward/payout request lifecycle, so this must be designed rather than trusting a client-supplied amount.
2. Re-authorize the Supabase connector so the exact Staging project, migration history, tables and RPCs can be inspected read-only.
3. After separate approval, apply the reviewed wallet migration to Staging only and run non-monetary acceptance tests.
4. Implement provider adapters only after sandbox credentials/API packs are supplied; keep payment methods disabled until sandbox verification and explicit release approval.
5. Resolve SMTP/rate-limit, send the missing MEMBER invitation once, and run the three-role live tests.
6. Deploy Worker Recovery to Staging only after its RPC/schema is verified; then test and activate the five-minute scheduler with explicit deployment approval.

Production changes and real transfers require separate explicit approval.


## Provider onboarding research — 1 December 2026

- Plugin discovery found a Stripe connector, but Stripe's official global availability list does not list Bangladesh as a supported merchant country. Do not build Stripe as the Bangladesh merchant default or attempt onboarding by misrepresenting the business location.
- SSLCOMMERZ official sandbox registration is available at https://developer.sslcommerz.com/registration/ and its current sandbox developer portal documents hosted checkout, IPN and server-side Order Validation. Sandbox registration and merchant credentials still need to be created by the business owner.
- bKash official Merchant application is available at https://www.bkash.com/en/business/merchant. The form requests merchant/shop name, contact person, phone, email, NID status, trade licence details and bank-account status. Do not submit invented business/legal details.
- Nagad official site exposes a Be a Merchant route at https://nagad.com.bd/en/; direct API/sandbox documentation and merchant credentials were not publicly confirmed in this research. Request the official integration pack from Nagad after merchant onboarding.
- No merchant application was submitted, no legal/business details were invented, no fee accepted, and no credentials or secrets were created.
- The user authorized connecting suitable apps/services. This authorizes discovery and integration preparation, not signing legal declarations, submitting unknown legal data, accepting paid plans, or initiating real-money activity.

## Current access recheck — 1 December 2026

- Supabase account link MASTER WORLD VIP returned an empty project list.
- Supabase account link Primary returned an empty project list.
- Until the user reauthorizes the Supabase connector with the intended Staging project permission, no live schema inspection, migration, Edge Function deploy, or scheduler activation can be performed.

## Follow-up execution check — 1 December 2026

- Retried the connected Supabase account link `MASTER WORLD VIP` using the available Supabase connector: project list still returned empty (`projects: []`). This confirms the authorization/access blocker remains; no Staging schema read, Edge Function deploy, or database change was performed.
- Re-checked open PR #45 (wallet RPCs) and PR #43 (Worker Recovery): both remain open and unmerged. The wallet PR still has no authenticated Edge Function wrapper; Worker Recovery still has no Staging deployment or active scheduler.
- Searched the available app/plugin directory for SSLCOMMERZ, bKash, Nagad, and Bangladesh merchant/payout integrations. No matching payment-provider connector was returned. Stripe was returned, but it is not an appropriate Bangladesh merchant default; no Stripe installation or merchant application was attempted.
- SSLCOMMERZ Sandbox implementation remains blocked on owner-created Sandbox Store ID/password. No credentials were supplied or stored. The implementation must verify server-side IPN signature/notification and then perform server-side Order Validation before any wallet credit; browser redirect alone must never credit a wallet.
- Trust Wallet remains unconfigured until the owner chooses the supported network and token; crypto deposits/payouts remain disabled.
- MEMBER invitation HTTP 429 and three-role live acceptance/password/permission tests remain pending; no repeated invitation was sent.
- No merchant application was submitted, no fees accepted, no production migration, no real payment or payout, and no secrets changed.

## Owner follow-up — request to remove remaining blockers (1 Dec 2026)

- Re-authorisation/access check repeated against the connected `MASTER WORLD VIP` Supabase link. The connector still returns an empty project list (`projects: []`); this is not evidence of Staging access. No Staging database query, Edge Function deployment, or Scheduler activation was attempted.
- PR #45 (Member Wallet atomic RPCs) and PR #43 (Worker Recovery) were re-read; both remain OPEN and UNMERGED. Existing disposable PostgreSQL CI evidence remains valid only for that disposable test environment, not live Staging.
- Gmail search surfaced two Supabase invitation-notification threads, but did not establish that the MEMBER invitation was accepted or that the HTTP 429 rate limit has cleared. No additional invitation was sent to avoid repeated throttling.
- Trust Wallet network/token has not been selected. No deposit address, wallet key, seed phrase, or crypto payment route has been generated. Crypto transfers are not inherently fee-free; network fees and asset/network compatibility must be made explicit before enabling deposits.
- No payment app connector for SSLCOMMERZ, bKash, or Nagad was available in the plugin directory search. Free Sandbox testing is distinct from free live merchant processing; no account or merchant application was submitted.
- Next safe actions once access/owner inputs are available: inspect Staging schema read-only; implement and test a server-side Wallet Edge Function with trusted source-event/amount validation; reconcile Worker Recovery branch schema before deployment; resolve email invitation throttling and verify OWNER/ADMIN/MEMBER sign-in and permission matrix.
- No production migration, live payment, withdrawal, crypto transaction, merchant application, fee acceptance, or secret update was performed.


## Owner decision — enable all three crypto network options (1 Dec 2026)

The owner selected **all three** network/token options for the MASTER WORLD VIP crypto-payment roadmap:

1. **TRON — USDT TRC20**
2. **BNB Smart Chain — USDT BEP20**
3. **Ethereum — USDT ERC20**

Implementation requirements:
- Present these as three distinct selectable network/token routes; never treat the token symbol USDT as sufficient to identify a network.
- Keep each route disabled for real deposits and withdrawals until its own deposit-address/custody model, server-side transaction verification, confirmation/finality policy, duplicate/replay protection, minimum amount, fee disclosure, refund handling, and payout controls are implemented and tested.
- Never request, store, or expose a wallet seed phrase or private key in chat, GitHub, client-side code, or ordinary application settings.
- Do not generate or publish deposit addresses until an approved wallet custody/address-generation design exists. A Trust Wallet connection does not itself provide a safe server-side member deposit-address system.
- Record network fees and possible exchange/bridge risks transparently; do not advertise crypto as fee-free.
- Maintain separate per-network configuration and transaction identifiers; reject wrong-network transfers and duplicate transaction hashes.
- Do not enable real-money crypto activity or move funds without a separately approved custody/provider design and explicit owner release approval.

Status:
- Owner's network selection is complete: all three routes are selected for design.
- Production crypto integration, wallet custody, deposit address generation, on-chain verification, member withdrawal/payout and live transactions are **not implemented or verified**.
- This selection does not imply that any Trust Wallet connection, blockchain account, token contract, merchant approval, or live payment route has been created.

Remaining blockers remain unchanged: Supabase connector project list is empty (Staging access unavailable); wallet PR #45 and Worker Recovery PR #43 remain open/unmerged; authenticated wallet Edge Function and trusted source-event validation remain pending; provider sandbox credentials/adapters remain pending; MEMBER invitation HTTP 429 and three-role live tests remain pending. No Production change or money movement was performed.


## Owner request — complete remaining work and add no-API payment methods (1 Dec 2026)

- Rechecked PR #45: OPEN, draft, unmerged. Its disposable PostgreSQL wallet RPC tests passed on the previously recorded tested commit, but the latest head includes the updated handover only; no authenticated Wallet Edge Function or Staging deployment is verified.
- Rechecked PR #43: OPEN, unmerged. Worker Recovery has not been deployed to Staging and the five-minute schedule is not active.
- Rechecked Supabase MASTER WORLD VIP connector: `projects: []`. Staging schema inspection/deployment remains blocked until the user reconnects/authorizes the intended project.
- Added `PAYMENT_RAILS_NO_API_AND_BANGLADESH_COMPLIANCE_BN.md` on branch `feat/manual-bank-transfer-wallet-rails-20261201`. It specifies manual bank transfer/counter deposit with receipt plus bank-statement reconciliation, manual bank payout to a verified same-name beneficiary, and conditional cash/MFS workflows only where a real operating location and provider account terms permit them. It is a design document, not deployed code or a live payment method.
- Critical legal correction: Bangladesh Bank's consolidated FE Circular dated 29 October 2026 reiterates that virtual-asset/virtual-currency transactions in/from/to Bangladesh and facilitation of exchange/transfer/trading are not permitted. Therefore the previously selected USDT TRC20, BEP20 and ERC20 routes must remain disabled and must not be implemented/advertised for the Bangladesh-facing service unless qualified legal/compliance review and written authorization establish a lawful route. Official circular: https://www.bb.org.bd/mediaroom/circulars/fepd-2/oct292026fepd-209e.pdf. The earlier all-three selection is recorded as historical preference only, not permission to activate.
- Bangladesh Bank describes domestic MFS categories including cash-in/out, P2P, P2B and B2P, but this does not mean personal P2P accounts may be used as merchant collection or business payout channels. Use only provider-permitted account types and transaction purposes. Official overview: https://www.bb.org.bd/en/index.php/financialsystems/paysystems.
- No merchant/API application, business bank beneficiary, member payout destination, receipt storage, Edge Function, database migration, Staging/Production deployment, or money movement was created/performed. Manual bank rails still require the owner's actual business beneficiary details and a compliant operating process.
- Next safe technical sequence: (1) restore Supabase Staging access; (2) inspect exact schema; (3) implement deposit evidence and withdrawal request lifecycle plus authenticated Edge Functions and reconciliation tests on a feature branch; (4) deploy/test Staging only after review/approval; (5) resolve MEMBER invite 429 and three-role tests; (6) reconcile Worker Recovery schema and deploy/schedule only after Staging proof.
- This update does not claim the six remaining workstreams are complete. It records the latest blockers and the no-API payment architecture for implementation.


## Latest owner follow-up recheck — 1 Dec 2026

- Supabase connector was rechecked again against the MASTER WORLD VIP link; response remains `projects: []`. No Staging project could be selected, so no schema inspection, SQL change, Edge Function deployment or Scheduler activation was possible.
- Wallet PR #45 remains OPEN and UNMERGED according to the PR state. Its previously recorded PostgreSQL 17 disposable CI test is not a live Staging test. The member-authenticated Edge Function/source-event validation remains unimplemented.
- Worker Recovery PR #43 remains OPEN and UNMERGED; no Staging deploy or five-minute schedule is verified.
- Payment Rails PR #46 was created as a DRAFT and is OPEN/UNMERGED. It contains documentation only: manual bank deposit/payout architecture, reconciliation and safety gates, and the Bangladesh crypto compliance hold. It is not deployed code and does not create a live payment method.
- The three USDT network options must stay disabled for the Bangladesh-facing service pending qualified legal/compliance confirmation and written authorization. Do not use personal P2P, VPN, foreign-wallet or other workaround routes.
- No application, invitation resend, provider credential creation, real-money transfer, Production migration, or Staging deployment was performed during this recheck.
- The next required user action is to reconnect/re-authorize the Supabase app for the intended MASTER WORLD VIP Organization and Staging project. After the connector returns the correct project, inspect schema/migration history read-only before implementing any wallet/deposit/withdrawal functions. The user must personally supply real business beneficiary information and provider-issued sandbox credentials where applicable.
- Current result: status and design documentation updated; requested live implementation and six workstreams are **not complete** because access and external prerequisites remain unavailable.
