# MASTER WORLD VIP — Neon Staging Auth / Wallet / Worker Security Audit

**তারিখ:** ১ ডিসেম্বর ২০২৬ (Asia/Dhaka)  
**Repository:** `rakib12301111-droid/master-world-vip`  
**Audit branch:** `neon-staging-auth-wallet-worker-hardening`  
**Neon project:** `MASTER-WORLD-VIP-STAGING` (`bold-leaf-39432729`)  
**Branch:** `staging` (`br-flat-sky-bi0vszbb`)  
**Database:** `master_world_vip`  
**Production Supabase ref:** `lztbbrzeuyjkuiyzrsxp` — এই audit-এ স্পর্শ করা হয়নি।

## 1. Read-only inspection evidence

- Neon project/branch status: `ready`; PostgreSQL 17.12.
- Connected database role: `mwvip_app`.
- Neon database-এ `public` schema-র 13টি table এবং `mwvip_private` schema-র 10টি function পাওয়া গেছে।
- `public.schema_migrations`-এ `20261201170000 / neon_auth_wallet_worker_compat` রেকর্ড আছে।
- `wallet_ledger`, `customer_orders`, `worker_jobs`, `user_roles`, `auth_identity_links`—প্রতিটি table-এ 0 row।
- Read-only catalog inspection ছাড়া কোনো row insert/update/delete, migration apply, payment, payout বা worker execution চালানো হয়নি।

## 2. Security blockers — must fix before live transaction

### A. Database runtime role is over-privileged
Catalog read-back shows `mwvip_app` has:
- `rolbypassrls = true`
- `rolcreaterole = true`
- `rolcreatedb = true`
- Ownership/ALL-like privileges on application tables.

This is not an acceptable least-privilege runtime identity for an application-facing API. Do not expose its connection string to browser code or public clients. Create a separate non-owner runtime role with only the required schema/function privileges, keep migrations/DDL under a separate owner role, rotate credentials through the secret manager, and prove the new role cannot perform direct ledger/table writes.

### B. RLS and private function exposure
- RLS is disabled on all 13 inspected application tables.
- `mwvip_private` schema ACL currently grants USAGE to PUBLIC.
- Four SECURITY DEFINER functions currently show PUBLIC EXECUTE: `claim_next_worker_job`, `get_member_wallet_balances`, `post_admin_profit`, `worker_job_action`.
- All ten inspected functions are SECURITY DEFINER and accept actor/member UUID arguments; a database function must not trust caller-supplied identity as proof of authentication.

Before any API goes live:
1. Revoke PUBLIC schema USAGE and PUBLIC EXECUTE from all private functions.
2. Grant only the intended function allowlist to the dedicated backend runtime role.
3. Separate function owner from runtime role.
4. Implement server-side Supabase JWT verification (signature via trusted JWKS, issuer, audience, expiry, subject) before resolving the immutable Supabase subject through `auth_identity_links`.
5. Never accept a user UUID or role from request body as authenticated identity.
6. Add explicit authorization checks inside every privileged RPC and negative tests for forged/expired/wrong-audience JWTs.
7. Add tenant/member isolation at the API and database boundary. Do not treat SECURITY DEFINER as a substitute for authorization.

### C. Payment and payout are not provider-verified
- `record_verified_payment` is a database function; its existence does not establish a valid SSLCommerz/bKash/Nagad/Trust Wallet provider signature or settlement.
- `review_member_payout` accepts a provider reference string; that alone is not proof that funds were transferred.
- No provider sandbox credentials, webhook verification result, or payout settlement evidence was available in this Neon inspection.
- Keep payment credit, payout paid-state, refunds and external transfers disabled until provider sandbox signature verification, event replay/idempotency, amount/currency/order binding, reconciliation and negative tests pass.

### D. Worker recovery is implemented as database logic, not a running scheduler
- `recover_expired_worker_jobs` exists, and worker lease/retry structures are present.
- No worker runtime deployment, authenticated invocation, recurring trigger, heartbeat, monitoring or scheduler execution was verified in this audit.
- Do not enable recurring work until a separate runtime identity is in place, recovery API is authenticated, bounded batches and kill-switch are tested, and a staging canary completes with logs.
- A scheduled GitHub Actions run is best-effort and must not be described as guaranteed 24/7 execution.

## 3. Supabase Auth ↔ Neon integration design

Keep Supabase Auth as the sole identity provider. Neon stores application data and a mapping from trusted Supabase `sub` UUID to an internal local user UUID. The backend must validate the Supabase access token using the project's trusted JWKS/issuer configuration, then perform a server-side identity lookup. Neon must never mint a replacement identity or trust a caller-provided role. Role changes remain controlled by trusted Owner/Admin authorization logic and audited server-side.

The current `auth_identity_links` table is only a mapping structure; its existence does not prove JWT verification or a working Auth-to-Neon connection. No live Supabase Auth test was possible from this read-only Neon inspection.

## 4. Safe verification plan

1. Build a least-privilege runtime role and separate migration-owner role in Staging.
2. Harden schema/function ACLs and table access; verify PUBLIC cannot use private schema or execute privileged functions.
3. Add Supabase JWT verification adapter and identity mapping lookup in the existing backend, with automated positive/negative tests.
4. Add disposable test identities (Owner/Admin/Member) only through a controlled Staging Auth setup; never copy Production users.
5. Exercise wallet credit/debit/hold/release using synthetic Staging fixtures in a transaction that is rolled back, then verify idempotency, overdraft rejection, cross-member denial and payout lifecycle.
6. Verify worker claim, lease heartbeat, expired-lease recovery, retry/dead-letter, duplicate prevention, kill switch and bounded scheduler.
7. Connect payment provider sandboxes one by one; validate signed webhook and provider-side transaction status before allowing ledger posting.
8. Record run IDs, logs, exact test outcomes and cleanup proof. Only then consider a Staging-only migration/apply/deploy step after a target-locked backup and restore drill.

## 5. Explicit non-actions

- No Supabase Production project or Production database was accessed or changed.
- No Production migration, data migration, auth provisioning, function deployment, payment, refund, payout or worker activation was run.
- No paid plan, billing, Railway project/service or external payment account was created.
- No secret, password, token, private key or database URL is recorded in this document.

## 6. Current outcome

**Neon connectivity and schema discovery: PASS.**  
**Wallet/Worker schema presence: PASS (structure only).**  
**Supabase Auth JWT validation against Neon: NOT VERIFIED.**  
**Least-privilege database security: FAIL / BLOCKED.**  
**Wallet real transaction lifecycle: NOT RUN.**  
**Worker runtime/scheduler: NOT RUN.**  
**Payment sandbox and payout: NOT RUN.**  
**Production changes: NONE.**

This report records verified facts and blockers; it does not claim end-to-end completion.


## 7. Follow-up Staging hardening (1 December 2026)

Actions completed after the initial audit, on the existing Neon Staging branch only:

- Created dedicated login role `mwvip_api_ro` using Neon role API with `read_only` access scoped to database `master_world_vip` and schema `mwvip_private`.
- Verified `mwvip_api_ro`: `rolsuper=false`, `rolcreaterole=false`, `rolcreatedb=false`, `rolbypassrls=false`.
- Verified it cannot directly SELECT or INSERT `public.wallet_ledger`, cannot SELECT `public.auth_identity_links`, and cannot execute wallet balance, wallet posting, or worker recovery functions. This is a fail-closed staging role, not yet a usable application runtime.
- Revoked PUBLIC schema privileges on `mwvip_private`, revoked PUBLIC EXECUTE on all functions in that schema, and changed default privileges for future functions created by `mwvip_app` so EXECUTE is not granted to PUBLIC.
- Read-back verification: no PUBLIC routine grants remain in `mwvip_private`; schema ACL lists only `mwvip_app` and `mwvip_api_ro`.

Still unresolved:
- Existing `mwvip_app` remains privileged (`CREATEROLE`, `CREATEDB`, `BYPASSRLS`) and must be split into a protected migration/owner identity and a restricted runtime before application deployment.
- The new `mwvip_api_ro` is intentionally not granted identity-table reads or privileged RPC execution until JWT verification and per-member authorization are implemented. Do not put its password in source control, browser code, or chat.
- RLS policies are not yet enabled: doing so without correct Supabase-subject-based policies could break trusted backend operations; adding broad policies would weaken isolation. Keep live wallet operations blocked until policy tests exist.
- Supabase JWT/JWKS verification, Worker runtime, scheduler, payment sandbox and payout lifecycle remain unverified/not deployed.
- No production system or production data was changed. No Staging ledger rows or payment/payout events were created.


## 8. Supabase Staging dependency check

The existing repository handover identifies a separate Supabase Staging Auth project:
- Project ref: `awatzrapqrteybgspqlq` (`MASTER-WORLD-VIP-STAGING`), distinct from Production ref `lztbbrzeuyjkuiyzrsxp`.
- The existing manual `validate-staging-supabase.yml` workflow requires Staging-only GitHub Actions secrets for Supabase URL, anon key, access token, database URL and three distinct Owner/Admin/Member test accounts.
- The repository's 27 November readiness record says those secrets and successful three-account Auth/RBAC/worker acceptance were not confirmed at that time.
- This audit did not read or modify GitHub secret values and did not run that migration/deploy workflow. No live Supabase Staging JWT was issued or verified against Neon.
- Before Neon can trust Supabase Auth, the backend must be configured against the explicitly intended Supabase Staging issuer/JWKS and audience; do not silently point it at the Production issuer. The three Staging test identities must pass fresh login and role tests first.

This separates the two Staging resources: Supabase Staging Auth (`awatzrapqrteybgspqlq`) and Neon Staging database (`bold-leaf-39432729`). Their matching display names do not automatically connect them.


## 9. Owner decision — Worker Runtime (1 December 2026)

The project owner delegated the runtime choice. Selected **Neon Functions first** for the existing Neon Staging project, avoiding a new hosting project and potential Railway hosting charges. Railway remains a later fallback only if measured requirements exceed Neon Functions.

Fresh read-only checks:
- Neon Staging project `bold-leaf-39432729`, branch `br-flat-sky-bi0vszbb`, database `master_world_vip` still has 13 application tables.
- Neon Functions list is empty: no function has been deployed.
- Postgres roles currently listed: `mwvip_api_ro` and `mwvip_app`. A separate protected migration owner and a restricted writable runtime identity are not yet established.
- PR #49 remains open on branch `neon-staging-auth-wallet-worker-hardening`; it has not been merged to main.
- The Staging validation workflow is manual-only and targets Supabase Staging ref `awatzrapqrteybgspqlq`; no successful run or secret readiness was established in this check.

Implementation remains gated on verified Staging JWT/JWKS issuer and audience configuration, three distinct Staging test identities, least-privilege role split, subject-bound RLS policies, and provider sandbox credentials. Do not deploy an unauthenticated worker endpoint or grant broad table/function privileges as a shortcut. Do not create Railway resources or incur hosting charges without a separate cost approval.

**Current status remains:** JWT verification NOT VERIFIED; Wallet RLS/credit/debit/payout NOT RUN; Neon Function NOT DEPLOYED; Worker Scheduler NOT RUN; Payment Provider Sandbox NOT CONNECTED; Production changes NONE.
