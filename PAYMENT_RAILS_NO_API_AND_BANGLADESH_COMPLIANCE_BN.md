# MASTER WORLD VIP — No-API Deposit & Withdrawal Rails

Date: 1 December 2026
Branch: `feat/manual-bank-transfer-wallet-rails-20261201`
Status: design specification only; not deployed or enabled.

## Owner request

Add payment and withdrawal methods that do not require a merchant API application. The permitted design is manual settlement with strong evidence and dual-control checks, not pretending to be an automated gateway.

## Methods that can be prepared without a gateway API

### Deposit
1. **Bank transfer / bank counter cash deposit to the business's own bank account** — show the business-approved bank beneficiary and exact reference/order code. Member uploads receipt and sender/reference details. Admin verifies the credit in the actual bank statement before the order is funded or wallet credited.
2. **Cash received in person at an approved business counter** — only if the business actually operates a staffed collection point and issues a numbered receipt. Two-person cash count and daily reconciliation required. Do not advertise a non-existent office/counter.
3. **MFS transfer** — do not assume a personal bKash/Nagad/Rocket P2P number can be used as a business checkout. Use only a provider-permitted transaction type and account; merchant/business collection may require provider onboarding. Until written provider terms or approved account type are confirmed, keep this route unavailable. A member-submitted screenshot alone is never proof of settlement.

### Withdrawal
1. **Manual bank transfer to a verified same-name member bank account** — member requests payout; system checks available ledger balance; server places an idempotent payout hold; OWNER/authorized finance operator checks identity, account ownership and sanctions/fraud flags; operator sends transfer from the business bank account; second-person reconciliation records bank reference; only then mark paid. If rejected/expired, release the exact hold.
2. **Manual MFS disbursement** — only through an account/provider arrangement that explicitly permits business-to-person disbursement. Do not route business payouts through personal P2P accounts to evade onboarding.
3. **In-person cash payout** — only at a real, approved staffed office with identity check, dual custody, signed receipt and cashbook reconciliation. Keep disabled until such a location and controls exist.

These rails avoid a payment-gateway API integration, but they do not remove bank/MFS account terms, identity checks, tax, AML, consumer-protection or other legal obligations. A business bank account and an authorized payment purpose may still be required. Never claim a route is approved without documentary confirmation.

## Required server-side workflow before implementation

- Deposit request fields: member/order ID, expected amount/currency, selected permitted rail, unique order/reference code, submitted sender name and masked account/phone, receipt object key, status, reviewer, verified bank/MFS reference, timestamps and audit correlation ID.
- Deposit states: `created -> evidence_submitted -> under_review -> verified -> settled`; terminal alternatives: `rejected`, `expired`, `refunded`, `disputed`.
- A member-uploaded image or SMS is evidence only. Wallet credit/order funding occurs only after an authorized reviewer verifies the incoming amount and reference against the actual account statement/authorized provider record.
- Withdrawal request fields: member ID, currency, amount, selected payout rail, verified beneficiary record ID (not raw account credentials in general metadata), idempotency key, review/approval actors, payout reference, status and audit correlation ID.
- Withdrawal states: `requested -> risk_review -> approved -> held -> processing -> paid`; terminal alternatives: `rejected`, `cancelled`, `failed`. Release only the exact hold on a valid cancellation/failure. Never release a hold and pay the same request.
- Enforce server-side member session/role validation, amount and currency validation, available-balance checks, rate limits, duplicate reference/receipt/hash detection, immutable event log, private receipt storage, signed short-lived URLs, reviewer separation, daily reconciliation and dispute/refund handling.
- No client-side direct writes to financial tables. Never trust a client-supplied amount or a screenshot as settlement proof. Do not store full card numbers, PINs, OTPs, passwords, seed phrases or private keys.
- Commission is not wallet income: retain existing rule of 20% for settled STANDARD_BDT and 35% for settled HIGH_VOLUME_USD; only calculate after verified customer settlement and accepted work, not on deposits or member top-ups.

## Crypto compliance hold — Bangladesh

Do **not** implement, advertise, enable or facilitate the three previously selected USDT routes (TRC20, BEP20, ERC20) for a Bangladesh-operated service at this time. Bangladesh Bank's consolidated FE Circular issued 29 October 2026 reiterates that transactions in/from/to Bangladesh to obtain virtual assets/virtual currencies and facilitation of their exchange, transfer or trading are not permitted. Official sources:
- Bangladesh Bank consolidated circular, 29 October 2026: https://www.bb.org.bd/mediaroom/circulars/fepd-2/oct292026fepd-209e.pdf
- Bangladesh Bank's explanation of permitted domestic MFS categories (Cash-in/out, P2P, P2B, B2P, etc.; subject to provider rules): https://www.bb.org.bd/en/index.php/financialsystems/paysystems

The earlier owner selection of all three networks is retained as historical preference only, **not an authorization to activate them**. Remove crypto deposit/withdrawal from the Bangladesh-facing payment UI until Bangladesh-qualified legal/compliance advice and written regulatory/provider authorization confirm a lawful route. Do not suggest VPN, P2P exchange, foreign wallet, or personal-account routing as a workaround.

## Current technical prerequisites and blockers

- Existing wallet migration has service-role-only atomic RPCs for task rewards/refunds/payout holds/releases, with disposable PostgreSQL CI evidence. It does not yet provide a member-authenticated API, deposit requests, withdrawal-request lifecycle, or actual bank reconciliation.
- Add a server-side Edge Function/API and database lifecycle only after reading the exact Staging schema and validating compatibility. Supabase connector currently returns `projects: []`; no Staging write/deploy is possible until access is restored.
- Existing PR #45 (wallet RPCs) is still open/unmerged; PR #43 (worker recovery) is still open/unmerged and has schema compatibility risks. Do not merge either solely to claim completion.
- SSLCOMMERZ/bKash/Nagad API adapters still require owner-created sandbox credentials and/or provider onboarding. Manual bank transfer does not need those API adapters, but does require a verified business beneficiary and approved operating procedure.
- MEMBER invite 429, MEMBER acceptance, and live OWNER/ADMIN/MEMBER permission tests remain pending.
- Worker Recovery Staging deployment and five-minute schedule remain pending.

## Release gates

1. Restore Supabase Staging access; inspect project ref, migration history and schema read-only.
2. Implement the request tables and server-side Edge Functions on a feature branch; test against disposable PostgreSQL and add negative tests.
3. Verify a real business bank beneficiary and permitted collection/payout procedure outside ChatGPT; store only public beneficiary display details.
4. Run Staging acceptance with non-monetary test records and prove no credit on unverified receipt, no overdraft, no duplicate credit, no duplicate payout and correct hold release.
5. Owner reviews the UI, limits, fees, evidence retention, dispute/refund process and operating/legal status.
6. Explicit owner approval before Staging activation; separate explicit approval before any Production migration or real-money operation.

No real transfer, merchant application, fee acceptance, crypto transaction, Production migration, or Staging deployment was performed by this document.
