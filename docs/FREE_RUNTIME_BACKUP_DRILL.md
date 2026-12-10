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
