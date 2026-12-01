# MASTER WORLD VIP — Multi-Provider Payment Roadmap (বাংলা)

তারিখ: ১ ডিসেম্বর ২০২৬
Branch: `clean-rebuild-master-world-vip`
Project: নতুন Supabase `arjgfuerunsxkonfkord`

## Owner decision recorded

OWNER চান একাধিক payment method একসঙ্গে সমর্থিত হোক; একটি provider-এ সীমাবদ্ধ নয়।

Planned method groups:
1. SSLCOMMERZ hosted checkout — cards and the payment channels enabled for the merchant account.
2. bKash Merchant API.
3. Nagad Merchant API.
4. Trust Wallet — separate crypto-wallet/on-chain flow, not treated as a conventional payment gateway.
5. Bank transfer — manual reconciliation only; uploaded receipt/screenshot is never sufficient proof by itself.
6. Future international gateways can be added through the same adapter interface after merchant eligibility and sandbox approval.

## Implemented in source (not deployed)

- Provider-neutral database RPC `mwvip_private.verify_and_record_payment(...)` atomically records verified evidence and funds an approved, quoted order.
- Exact callback duplicate is idempotent; conflicting provider event/transaction evidence is rejected.
- Payment amount and currency must exactly match the OWNER/ADMIN-approved order quote.
- Payment RPC is service_role-only. Browser roles cannot call it or write payment records.
- `public.payment_method_catalog` stores display metadata only; it does not store credentials.
- Seeded methods: `sslcommerz`, `bkash_merchant`, `nagad_merchant`, `trust_wallet`, `bank_transfer`.
- All methods are disabled by default. A method cannot be enabled unless status is `production_approved`.
- Provider secrets must be stored only as Supabase Edge Function secrets, never in GitHub source, browser JavaScript, this catalog, screenshots, or ChatGPT.
- Disposable PostgreSQL tests cover atomic payment funding, duplicate callback idempotency, amount mismatch rejection, service-role-only RPC grants, and disabled multi-provider catalog.

## Provider-specific implementation gates

### SSLCOMMERZ
- Create sandbox merchant credentials.
- Server-side session creation only.
- Receive IPN on a Supabase Edge Function.
- Validate each notification by calling SSLCOMMERZ Order Validation API; verify transaction ID, status, amount, currency and order mapping before calling the private atomic RPC.
- Never trust browser success redirect alone.
- Official docs: https://developer.sslcommerz.com/ and https://developer.sslcommerz.com/doc/v4/

### bKash Merchant
- Requires merchant onboarding and sandbox credentials.
- Implement server-side token/session/payment execution and server-side payment query/verification according to the merchant API version assigned to the account.
- Do not treat a frontend callback or customer screenshot as payment confirmation.

### Nagad Merchant
- Requires merchant onboarding and sandbox credentials.
- Implement the merchant gateway's server-side signature/checksum validation and transaction verification according to the current merchant integration pack.
- Do not trust browser return parameters alone.

### Trust Wallet
- Trust Wallet is a user-controlled wallet application, not the settlement authority.
- A supported wallet-connect flow must request a transaction on a specific chain and token.
- Before enabling, OWNER must choose the chain/network and exact token (for example, USDT on a named chain); no chain or token is assumed.
- A trusted server-side chain RPC/indexer must verify recipient address, token contract, exact amount, transaction success, confirmations/finality, and unique transaction hash.
- A server-issued, expiring crypto quote must lock the exchange rate and required token amount. Chain, token contract, decimals, amount and destination address must be fixed per invoice.
- Only then may a verified crypto receipt be reconciled into the BDT/USD order quote. Do not reuse the BDT/USD provider RPC until a dedicated crypto evidence table and reconciliation rules are validated.
- Never request or store seed phrases, private keys, wallet recovery words, or remote signing access.

### Bank transfer
- Display business-owned receiving details only after OWNER supplies and verifies them privately.
- A customer upload is unverified evidence. Admin must reconcile bank statement/reference/amount/date before server records a verified payment.
- Separate reviewer and immutable audit event; no auto-funding from screenshot alone.

## Common safety rules

- All amounts are integer minor units or fixed-precision decimal at trusted backend boundaries; never trust client amount.
- Provider event ID, transaction reference and idempotency key must be unique.
- Verify signature/checksum and query provider's own transaction API before any verified state transition.
- Match exact order, merchant account, amount, currency and expected payment state.
- Handle duplicate, late, partial, overpaid, refunded, reversed and disputed events explicitly.
- Payment callback only creates payment evidence and funds the order; it does not directly create member earnings or Admin profit.
- Member reward and Admin profit can be posted only after task acceptance/order settlement under the existing ledger guards.
- Refunds remain separate from profit and require their own provider-side refund confirmation.
- Sandbox test first; production enablement requires OWNER approval, live credential verification, monitoring and rollback/kill switch.

## Still pending

- No provider merchant sandbox account/credentials have been supplied/configured.
- No provider-specific initiate-payment or webhook Edge Function is deployed.
- No live payment has been received or verified.
- Trust Wallet chain/token is not selected; no crypto transaction verification is implemented.
- Bank transfer receiving details and reviewer workflow are not configured.
- Production migration remains unapplied; payment methods remain disabled.
- Custom SMTP and MEMBER invitation remain separate pending work.

## Next owner inputs

1. For Trust Wallet: choose the exact network and token; do not send any seed phrase/private key.
2. Create the merchant sandbox accounts for SSLCOMMERZ, bKash and Nagad. Add credentials privately to Supabase Edge Function Secrets only after the provider adapters are ready.
3. Confirm business-owned bank receiving details through a secure private configuration route, not in public source or chat.
