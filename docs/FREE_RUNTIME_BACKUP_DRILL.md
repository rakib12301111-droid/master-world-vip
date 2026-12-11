# Free-tier JWT Runtime Tests & Backup/Restore Drill

Project: `arjgfuerunsxkonfkord`  
Repository branch: `free-runtime-backup-test-harness`  
Last connector verification: 2026-12-11  
Policy: zero paid resources, no production restore, no secrets in Git.

## 1. Verified platform state (read-only)

- Supabase project status: `ACTIVE_HEALTHY` (Postgres 17).
- Supabase organization plan: Free (previously verified).
- Supabase development branches: none.
- A branch cost quote returned USD 0.01344/hour. Do not create a branch under the zero-cost requirement.
- GitHub branch `free-runtime-backup-test-harness` is a code/documentation workspace only; it is NOT an isolated Supabase database.
- Current Edge Function inventory (all ACTIVE; all `verify_jwt: true`):

| Function | Version |
|---|---:|
| `owner-admin-permissions` | 3 |
| `worker-claim` | 3 |
| `customer-order-intake` | 3 |
| `work-access-gate` | 3 |
| `worker-recover-expired` | 3 |
| `admin-order-review` | 3 |
| `worker-job-action` | 3 |
| `role-gate` | 14 |

This is configuration evidence only. It does NOT prove role authorization works at runtime.

## 2. Real OWNER / ADMIN / MEMBER JWT runtime tests

The connected Supabase actions available in this session can inspect project metadata and function configuration, but do not issue real user sessions or invoke the deployed Edge Functions as authenticated users. Therefore no real runtime test has been run.

Run tests only from an OWNER-controlled trusted computer using the app's normal sign-in flow and short-lived sessions. Do not paste access tokens, refresh tokens, passwords, service-role keys, database connection strings, or Authorization headers into ChatGPT, GitHub, screenshots, or issue comments.

Before testing a function, inspect its deployed source and documented request contract. Do not guess request bodies or send production writes merely to test permissions. Prefer read-only test operations. Use a separate disposable test database for any write-path tests.

| Identity | Positive case | Negative cases |
|---|---|---|
| OWNER | OWNER-authorized operation succeeds | Missing/invalid/expired token; role impersonation; forbidden malformed input |
| ADMIN | Only explicitly owner-granted scopes succeed | OWNER-only governance; ungranted scope; other-member/tenant boundary |
| MEMBER | Own permitted dashboard/read operation succeeds | OWNER/ADMIN operation; privileged write; another member's data |

Cross-role checks:
- ADMIN token must be denied OWNER-only operations.
- MEMBER token must be denied OWNER/ADMIN operations.
- All roles: missing, malformed, expired/revoked, wrong-project/audience, and tampered tokens must be rejected.
- OWNER access is governed by the actual OWNER contract; do not assume an OWNER token should pass every ADMIN-only or MEMBER-only endpoint.

Record only role label (not email), function slug/version, method/path, expected status, actual status, request ID, UTC timestamp, and PASS/FAIL. Redact all credentials and personal data.

A case is PASS only after a real HTTP response matches the expected authorization result. `verify_jwt: true` alone is not a runtime test.

## 3. Free-tier database export

Supabase Free does not include managed daily backups. Supabase recommends manual logical exports using the Supabase CLI and off-site backup storage.

On an OWNER-controlled computer with Supabase CLI and PostgreSQL tooling installed:

1. Check installed versions and exact supported syntax:
   ```sh
   supabase --version
   supabase db dump --help
   ```
2. Use the official CLI backup procedure for the installed CLI version to export required schema, roles, and data. Keep the database URL/password in a secure local prompt or environment variable; never put credentials in shell history, scripts, or Git.
3. Confirm each dump is non-empty; record SHA-256, byte size, UTC timestamp, and CLI version.
4. Encrypt the dump before off-device/off-site storage. Store the encryption key separately.
5. Keep all dumps and secrets out of the repository.

Official guide: https://supabase.com/docs/guides/platform/backups  
CLI backup/restore guide: https://supabase.com/docs/guides/platform/migrating-within-supabase/backup-restore

## 4. Zero-cost restore drill

- Never restore over the live project.
- A real hosted Supabase restore drill requires a separate writable target. The quoted development branch cost is USD 0.01344/hour, so it is excluded.
- No separate zero-cost hosted target is currently provisioned. The hosted restore drill is therefore BLOCKED, not PASS.
- If a free local PostgreSQL/Supabase stack is available on a trusted computer, restore the dump locally and verify schema, migration history, extensions, roles, grants, RLS, critical row counts, and application smoke tests.
- A local PostgreSQL restore validates dump readability and much of the database restore process; it is NOT proof of Supabase platform backup recovery, Auth/Storage recovery, or Edge Function recovery.
- The Supabase local stack uses the CLI and a compatible container runtime (typically Docker Desktop on Windows/Linux). It runs locally and does not touch the hosted project unless an explicit remote target is selected.

Local development guide: https://supabase.com/docs/guides/local-development/cli/getting-started

## 5. Release and safety gates

- Login Release remains OFF until OWNER, ADMIN, and MEMBER positive and negative runtime tests are evidenced and reviewed.
- Wallet and Payment remain OFF.
- Do not modify the old Production project.
- Do not create paid Supabase branches/projects or upgrade the organization.
- Do not run in-place restore on the live project.
- Do not change Auth users/passwords, role assignments, RLS, grants, migrations, wallets, payments, referral bonus, or production data as part of this drill.

## 6. Current evidence-based result (2026-12-11)

- Supabase project health: VERIFIED (`ACTIVE_HEALTHY`).
- Edge Function inventory: VERIFIED (8/8 ACTIVE; 8/8 `verify_jwt: true`).
- Supabase development branch: NOT CREATED (zero-cost constraint).
- OWNER runtime JWT test: PENDING.
- ADMIN runtime JWT test: PENDING.
- MEMBER runtime JWT test: PENDING.
- Database export: PENDING OWNER-controlled CLI execution.
- Local restore drill: NOT RUN; requires a trusted computer with local PostgreSQL/container runtime.
- Supabase-hosted restore drill: BLOCKED pending a separate zero-cost hosted target.
- Login Release: OFF.

No runtime, export, or restore PASS is claimed without execution evidence.


## 7. Old Production project access and pre-delete backup gate (2026-12-11)

A fresh connector check was performed before any deletion or backup attempt:

- `list_organizations` returned only `MASTER-WORLD-VIP-NEW` (`lmwlfidntslkjfbzixqe`).
- `list_projects` returned only the new project `arjgfuerunsxkonfkord` (`ACTIVE_HEALTHY`).
- A direct read-only `get_project` request for the historical Production ref `lztbbrzeuyjkuiyzrsxp` returned a permission error: `You do not have permission to perform this action`.
- Therefore the old Production project is NOT currently accessible through this connected Supabase account/session. Its live schema, data, Auth users, Storage objects, Edge Functions, secrets/configuration, and available backup inventory could not be inspected or exported.
- No backup/export was performed, no old project was paused/deleted, and no new project was changed.

### Required owner-side access recovery

The Supabase connection must be authorized for the account that is actually a member of the old Production project's organization, with at least read access to the old project. If the old project belongs to a different Supabase organization/account, connect that correct account or invite the intended account with least-privilege read access. Do not share passwords, personal access tokens, database passwords, service-role keys, or JWTs in chat.

After access is restored, re-run read-only inventory first, then export a logical database backup using the official Supabase CLI procedure and separately inventory/download Storage objects and function source/configuration. Verify checksums and a restore target before considering deletion.

### Current deletion gate

**HOLD — do not delete `lztbbrzeuyjkuiyzrsxp`.** Supabase's current documentation states project deletion is permanent and removes the database, Edge Functions, Storage objects, backups, Auth data, API keys and related configuration. The Free plan backup guidance recommends regular manual exports with Supabase CLI; Storage objects are not included in database dumps. No deletion is safe until a verified backup and required non-database exports are available and a restore has been tested.

Official references:
- https://supabase.com/docs/guides/platform/backups
- https://supabase.com/docs/guides/platform/delete-project
- https://supabase.com/docs/guides/platform/migrating-within-supabase/backup-restore

**Evidence-based result:** old-project access = BLOCKED; old-project backup = NOT RUN; old/new parity comparison = BLOCKED; deletion = NOT PERFORMED; Login Release = OFF.

## 8. Fresh read-only security review (2026-12-11)

The new project's Supabase security/performance/health checks were re-run. The following findings were inspected with read-only SQL; no schema, grants, roles, or data were changed.

### Table grants and RLS

- `user_roles`, `owner_work_config`, `work_entitlements`, and `admin_permission_scopes` have RLS enabled and no policies. The current grant check confirms `anon` and `authenticated` have no direct SELECT/INSERT/UPDATE/DELETE grants on these four tables. This is consistent with their documented server-only access model; keep them closed to browser roles.
- `profiles` has RLS enabled and authenticated SELECT/UPDATE grants. Its two policies were inspected: SELECT is restricted to `user_id = auth.uid()`; UPDATE has the same row predicate and WITH CHECK, preventing a caller from moving the row to another user. This is policy-definition evidence; real cross-user JWT tests remain pending.

### SECURITY DEFINER RPC review

The linter reported four `SECURITY DEFINER` functions executable by `authenticated`. Read-only inspection confirmed:
- `anon` cannot execute any of the four functions; `PUBLIC` has no execute grant.
- All four functions set an empty `search_path`.
- `current_admin_permission_scopes()` returns `*` only to a JWT subject whose database role is OWNER; ADMIN receives only its allowlisted rows; other roles receive an empty array.
- `owner_list_admin_permission_scopes()` and `owner_manage_admin_permission_scope(...)` explicitly reject callers whose `auth.uid()` is not an OWNER. Scope assignment is allowlisted and targets an existing ADMIN.
- `set_designated_free_admin(...)` checks that `p_actor_user_id` equals `auth.uid()` and rejects non-OWNER callers before entitlement changes.

These checks explain why authenticated EXECUTE exists for the RPC interface, but they do not replace live OWNER/ADMIN/MEMBER JWT tests. The linter warnings remain recorded; do not revoke EXECUTE blindly because that may break the intended RPC contract. Verify the RPC behavior with real sessions before Login Release.

### Other current findings

- Leaked-password protection is disabled (security warning); this requires an OWNER decision in Auth settings and should be enabled before public login release.
- Four unindexed foreign keys and one unused index are performance findings; no index changes were made.
- The project remains `ACTIVE_HEALTHY`; eight Edge Functions remain ACTIVE with `verify_jwt: true`; four migrations are present; no development branch exists.

### Updated evidence status

- Direct table grants for four server-only tables: VERIFIED DENIED to `anon` and `authenticated`.
- Four SECURITY DEFINER RPC source/grant checks: REVIEWED; OWNER guards and empty search_path verified in database definitions; runtime tests PENDING.
- Profiles policy definition: VERIFIED owner-row predicate for SELECT and UPDATE; cross-user JWT runtime test PENDING.
- Leaked-password protection: WARNING / NOT ENABLED.
- Performance findings: DOCUMENTED / NO CHANGES.
- Old Production access, backup, parity comparison, and deletion gate remain as in section 7.
- Login Release remains OFF; Wallet/Payment and Referral Bonus remain OFF.

## 9. New-project completion constraints (2026-12-11)

### Leaked-password protection

The current Supabase Auth security advisor reports leaked-password protection disabled. The current official Supabase password-security documentation states that this feature is available on the Pro plan and above. This project is on the Free plan and the owner requires a zero-cost path, so this setting cannot be enabled on the current plan without an explicit paid-plan decision. No upgrade or billing change was made. Keep Login Release OFF until an acceptable password policy is chosen and the remaining authentication tests pass.

Official documentation: https://supabase.com/docs/guides/auth/password-security#password-strength-and-leaked-password-protection

### Runtime JWT test capability

The connected Supabase tools available in this session expose project metadata, SQL inspection, migrations, and Edge Function source/configuration, but no supported Auth sign-in/session issuance or authenticated Edge Function invocation action. No OWNER, ADMIN, or MEMBER credentials/tokens were requested or handled. The four reviewed function sources validate Supabase users and server-side roles/scopes, but source review is not a runtime authorization test.

### Release gate

- Free-plan leaked-password protection: UNAVAILABLE on current plan; no paid upgrade.
- OWNER/ADMIN/MEMBER positive and negative runtime tests: PENDING supported authenticated test harness/session.
- Edge Function source review: READ-ONLY REVIEWED for role-gate, work-access-gate, owner-admin-permissions, and customer-order-intake; no deployed code changed.
- Login Release: OFF.


## 10. Runtime dependency and release-readiness audit (2026-12-11)

A fresh read-only audit compared the live database catalog with all eight deployed Edge Function sources and the current clean-rebuild migration directory.

### Critical schema dependency gap

The live database currently contains only these five public tables:
- `user_roles`
- `profiles`
- `owner_work_config`
- `work_entitlements`
- `admin_permission_scopes`

The deployed `customer-order-intake` and `admin-order-review` functions reference `public.customer_orders` and `public.business_audit_events`, but both relations are absent from the live database (verified with `to_regclass`). The deployed worker functions call the private RPCs `mwvip_private.claim_next_worker_job`, `mwvip_private.recover_expired_worker_jobs`, and `mwvip_private.worker_job_action`; their supporting worker/order tables and private RPC schema are also not present in the five-table live inventory. Therefore these order/worker flows are NOT runtime-ready even though their Edge Function deployments are ACTIVE.

The clean-rebuild branch contains source migration `20261201120000_customer_order_worker_wallet.sql`. It defines customer orders, payment evidence, worker jobs/assignments, wallet and Admin-profit ledgers, refund reserve, business audit events, payment-method catalogue, and service-role-only worker/payment RPCs. This source file is not among the four migrations recorded as applied in the live database. The migration header explicitly requires disposable PostgreSQL validation first. It also creates financial/payment structures, so it must not be applied blindly to production or used to activate payments.

### Migration inventory discrepancy

- Live Supabase migration history: 4 applied migrations, latest `20261210212310_security_definer_acl_hardening`.
- Clean-rebuild GitHub branch migration directory: 5 SQL files, including the customer-order/worker/wallet migration and a referral-rewards migration.
- The customer-order/worker/wallet migration is not recorded as applied remotely. No migration was applied during this audit.
- Referral Bonus remains OFF; do not apply its migration as part of this readiness check.

### Function / role / policy findings

- All 8 deployed Edge Functions are ACTIVE and require JWT verification.
- `role-gate` checks a verified Supabase user, then resolves role from server-owned `user_roles`; OWNER receives `*`, ADMIN receives only explicit scope rows, MEMBER receives no ADMIN scopes.
- `work-access-gate` checks role, ADMIN `work.read` scope, and active eligible entitlement. Its current contract denies MEMBER without verified PAID entitlement and limits ADMIN_FREE to one OWNER-designated ADMIN.
- `owner-admin-permissions` checks the JWT subject's database role is OWNER before reading or changing ADMIN scopes.
- `customer-order-intake` and `admin-order-review` depend on the currently absent order/audit tables.
- Worker functions depend on the currently absent order/worker tables and private worker RPCs.
- Four SECURITY DEFINER RPC warnings remain. Read-only definitions show empty search_path and explicit OWNER checks for the owner-management RPCs; runtime JWT tests are still required. Do not revoke these intended authenticated RPC grants blindly.
- `profiles` SELECT/UPDATE policies restrict rows to `auth.uid()`; no runtime cross-user test has been performed.
- Server-only tables remain closed to browser roles.
- Four unindexed FK findings were confirmed: `admin_permission_scopes.granted_by`, `owner_work_config.designated_free_admin_id`, `owner_work_config.updated_by`, and `work_entitlements.granted_by`. One unused index remains on `work_entitlements`; no index DDL was run.

### Vercel deployment evidence

The Vercel project `master-world-vip-new` has a latest Production deployment in READY state, with aliases including `master-world-vip-new.vercel.app`. This confirms deployment readiness only; it does not prove backend function dependencies, Auth runtime, or user-facing workflows are working.

### Actions deliberately not taken

No production migration, table creation, index change, RLS/grant change, Auth setting change, role change, secret change, payment activation, wallet activation, referral activation, old-project deletion, or paid upgrade was performed. These require isolated validation and the applicable explicit approval. The source migration must first be tested on a disposable local PostgreSQL/Supabase environment; no zero-cost hosted test branch is available under the current constraint.

### Updated release decision

- Supabase project health: VERIFIED.
- Edge Function deployment/JWT configuration: VERIFIED (8/8).
- Core role-gate source review: REVIEWED; runtime authorization: PENDING.
- Customer-order and worker feature readiness: BLOCKED by missing live schema/RPC dependencies.
- Wallet/payment feature readiness: BLOCKED; schema source exists but is not applied and payment methods are intentionally disabled.
- Referral Bonus: OFF / NOT APPLIED.
- FK index improvements: PLANNED / NOT APPLIED.
- Vercel Production deployment: READY.
- OWNER/ADMIN/MEMBER real JWT tests: PENDING.
- Login Release: OFF.
- Wallet/Payment: OFF.
- Old Production deletion: HOLD until verified backup and restore.


## 11. Authorized customer-order/worker/wallet schema deployment (2026-12-11)

The OWNER explicitly authorized applying the customer-order/worker/wallet migration. Before touching production, the existing GitHub Actions workflow `Customer Order Worker Wallet — Disposable PostgreSQL Security Tests` ran against an isolated PostgreSQL 17 service.

- Workflow run: `48661982595` (run #43) — SUCCESS.
- The CLI-generated migration scaffold, disposable migration application, and SQL security/runtime test suite all passed.
- Tests covered RLS/FORCE RLS, browser-role grants, private service-role RPC grants, funded-order-only worker claim, lease/heartbeat, submit, retry/exhaustion, expired-lease recovery, verified payment and exact duplicate idempotency, amount/currency quote matching, disabled provider catalogue, unquoted-order rejection, immutable wallet ledger, and settlement-only commission constraints.
- No production URL, project secret, customer data, or payment provider was used by this validation.

After disposable validation passed, the authorized migration was applied to the new Supabase project `arjgfuerunsxkonfkord` using migration `20261210222503_customer_order_worker_wallet`. Read-back confirms it is recorded in migration history and all nine expected public tables plus private schema `mwvip_private` exist. All nine new public tables have RLS enabled and forced; `anon` and `authenticated` have no SELECT grants; `service_role` has the intended access. All five payment methods (SSLCOMMERZ, bKash, Nagad, Trust Wallet, Bank Transfer) remain disabled.

### Foreign-key index remediation

A second migration `20261210222537_foreign_key_indexes` added indexes for every FK lacking a suitable leading-column index. Read-back query now returns zero unindexed public foreign keys. Supabase Performance Advisor no longer reports the prior FK-index and unused-index issues.

### Post-deployment verification

- Live migration history now contains six migrations, including the two above.
- New order, payment, worker, assignment, wallet, Admin profit, refund reserve, audit, and payment catalogue tables all exist.
- All nine new operational tables are RLS-enabled and FORCE RLS.
- Private worker/payment RPCs are in `mwvip_private`; EXECUTE is denied to anon/authenticated and granted to service_role.
- Three role mappings (OWNER/ADMIN/MEMBER) exist; each account is email-confirmed and has a recorded prior sign-in. This metadata is not a fresh JWT authorization test.
- Eight Edge Functions remain ACTIVE with `verify_jwt=true`.
- GitHub checks triggered by validation commit `94b7b2529ed79f8a29312ef38c456fef358d0e29`: disposable PostgreSQL security tests SUCCESS; canonical `user_roles` guard SUCCESS; Auth security source checks SUCCESS.

### Remaining release gates

- Actual live JWT tests for OWNER, ADMIN, MEMBER and cross-role denial remain pending; connector has no supported Auth sign-in/session issuance or authenticated Edge Function invocation.
- Payment provider callback signature validation/sandbox test is not configured; payment methods remain disabled.
- Wallet ledger exists but has no activated deposit/withdrawal rails or live balance operations.
- Leaked Password Protection remains disabled because it is unavailable on the current Free plan; no paid upgrade was made.
- Four intentional authenticated SECURITY DEFINER RPCs still appear in Security Advisor. Their source has empty search_path and explicit OWNER checks where required; keep their intended grants pending runtime role tests rather than blindly revoking.
- Login Release remains OFF. Wallet/Payment and Referral Bonus remain OFF.
- Legacy project deletion remains on HOLD pending a verified backup and restore.



## 12. OWNER delegation and Gmail/Supabase access update (2026-12-11)

### OWNER delegation
The OWNER has explicitly delegated broad implementation authority to ChatGPT for building MASTER WORLD VIP across code, database, security, integrations, tests, documentation and deployment, within the capabilities and scopes actually granted by connected providers. This is an implementation delegation, not a transfer of ownership or account identity. OWNER retains final ownership, recovery, money, legal, and irreversible-action authority. No secrets, passwords, OTPs, or verification links may be copied into code, logs, or chat. Paid spend, new paid resources, and destructive deletion remain gated by explicit operation-specific confirmation and backup/restore proof.

### Gmail findings (last 7 days)
- Supabase support ticket `SU-590072` was created for the OAuth/connector access discrepancy. The only responses found were automated acknowledgement and plan-priority guidance; no human resolution or confirmed ownership transfer was present.
- The acknowledgement email contains an identity-verification link with a limited expiry. It was not opened by the agent; the OWNER should verify directly in the official Supabase Dashboard if they initiated the support request. Never paste the token into chat.
- GitHub notifications show several failed PR CI runs on feature branches (details below); these are not proof that the production deployment or previously passing disposable migration run regressed.
- Slack invitation to MASTER WORLD VIP from the MEMBER account remains available; it was not accepted automatically.
- GitHub Codespaces retention notice says the MASTER WORLD VIP Codespace is scheduled for deletion on 13 Dec 2026. Preserve/reopen it only if the OWNER still needs its uncommitted workspace state; do not assume repo commits are deleted.

### Supabase connector access restored
A fresh connector check now lists organization `MASTER-WORLD-VIP-NEW` (org `lmwlfidntslkjfbzixqe`) and project `arjgfuerunsxkonfkord`. Project status is `ACTIVE_HEALTHY`, Postgres 17.12. This supersedes the previous connector visibility blocker. The target project currently has six recorded migrations, all eight Edge Functions ACTIVE with JWT verification, and all expected operational tables present. The nine order/worker/wallet operational tables remain RLS-enabled; payment catalogue rows remain disabled. The four authenticated SECURITY DEFINER advisor warnings and Free-plan leaked-password warning remain open. Fresh OWNER/ADMIN/MEMBER JWT cross-role tests remain pending.

### Supabase OAuth feature news
Supabase announced public-alpha scoped access for OAuth apps on 8 Dec 2026: an OAuth app can be limited to selected projects and/or each member's own role. The current default ChatGPT connector's support for this feature is not assumed; project access was verified directly through the connector today. Database Token Access for Trusted Partners is a separate private alpha/invite-only feature and is not granted merely by approving ChatGPT OAuth. Do not apply for or enable broad database-token access as a shortcut; it can bypass RLS depending on access level.

### Recent failed feature-branch CI notifications (10 Dec 2026)
- Run `48498718699`, migration safety: referral reward checks fail because the checker expects a 15-minute cron schedule, while the workflow intentionally remains manual-only; this is a policy/test mismatch to reconcile, not permission to activate referral processing.
- Run `48498602529`, AI Co-Administrator readiness: one static check fails because the governance document wording does not exactly match the expected human OWNER authority phrase. The remaining boundary checks pass.
- Run `48498602394`, migration safety: the helpline verifier asserts an old PWA cache version (`mwvip-pwa-v37`) while the branch has advanced to v38; the check is stale.
- These are feature/PR branch checks, not the live Supabase migration validation run `48661982595`, which succeeded. Do not merge or deploy the feature branches until their checks are reconciled and pass.

### Current release gates
Login Release OFF; Wallet/Payment OFF; Referral Bonus OFF. No payment provider enabled, no paid plan upgrade, no old Production deletion. Continue safe implementation and provider-scope diagnostics; require real JWT role tests, fresh CI passes, payment sandbox proof and backup/restore evidence before release.
