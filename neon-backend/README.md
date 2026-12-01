# MASTER WORLD VIP — Neon Staging Backend

This is an isolated Free-tier staging backend for the existing MASTER WORLD VIP repository. It does not replace the Supabase Auth identity provider or change the Production database.

## Identity model

- Supabase Auth remains the identity provider.
- The API verifies each bearer access token by calling the configured Supabase `/auth/v1/user` endpoint with the project's public publishable key.
- The stable Supabase user UUID is used to look up the corresponding role in Neon `public.user_roles`.
- No passwords, OTPs, access tokens, service-role keys, or user records are copied to Neon.
- Requests fail closed if Supabase Auth environment values or a role mapping are absent.

## Neon Function environment

Required to enable authenticated application routes:
- `SUPABASE_URL`: URL for the intended Supabase identity project (not the legacy project).
- `SUPABASE_PUBLISHABLE_KEY`: public publishable key belonging to that exact Supabase project.

Neon injects `DATABASE_URL` automatically. Never place a database URL or service-role key in browser code or Git.

## API routes

- `GET /health` — database/runtime health only; reveals no secrets.
- `POST /v1/wallet/balance` — authenticated MEMBER, read-only BDT/USD ledger balance.
- `POST /v1/wallet/payout-request` — authenticated MEMBER, idempotent request plus balance hold; only the manual review method is accepted.
- `POST /v1/admin/settlements/:id/approve` — OWNER/ADMIN approval for a completed job whose customer order is already funded.
- `POST /v1/admin/payouts/:id/review` — OWNER/ADMIN review; releases a hold for rejected/cancelled/failed requests. A paid decision requires a provider settlement reference.
- `POST /v1/worker/claim` and `POST /v1/worker/jobs/:id/action` — authenticated MEMBER job claim, heartbeat, submit, and fail.
- `POST /trigger/worker-recovery` — accepts only Neon Function Trigger delivery for the named schedule.

## Financial safeguards

- BDT and USD are independent ledger currencies.
- Wallet entries are append-only, serialized per member/currency, and idempotent.
- Payout request holds reduce available balance; rejected/failed requests release the outstanding hold.
- Task rewards require a completed worker job and verified/settled customer payment, then OWNER/ADMIN approval.
- Admin commission is 20% for settled STANDARD_BDT orders and 35% for settled HIGH_VOLUME_USD orders only.
- Provider-specific payment callbacks are deliberately not exposed until official sandbox credentials and provider signature verification are configured. No payment method is enabled by this staging backend.

## Scheduler

A Neon trigger can invoke `/trigger/worker-recovery` every five minutes after the function is deployed and tested. Do not enable the trigger before deployment and authenticated integration tests pass. Neon Free computes scale to zero and may suspend at quota limits; this is not guaranteed always-on 24/7 compute.

## Safety

This staging branch has no imported member accounts or wallet balances. Do not seed real roles or balances with test identities. Production migration, real payout, and provider activation require separate verified approvals.
