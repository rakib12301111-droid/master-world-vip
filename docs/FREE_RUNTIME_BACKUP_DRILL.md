# Free-tier JWT Runtime Tests & Backup/Restore Drill

Project: `arjgfuerunsxkonfkord`  
Repository branch: `free-runtime-backup-test-harness`  
Policy: no paid Supabase resources, no production restore, no secrets in Git.

## What is verified remotely (2026-12-11)
- Supabase project is ACTIVE_HEALTHY.
- Eight Edge Functions are ACTIVE and all eight have `verify_jwt: true`.
- No Supabase development branches exist.
- A Supabase branch cost quote returned USD 0.01344/hour. Do not create one under the free-only constraint.
- GitHub repository branch creation is used as the no-cost code/documentation workspace. It is not a Supabase database branch and does not provide an isolated database.

## A. Real JWT runtime test matrix

Run only from an OWNER-controlled trusted machine using short-lived sessions issued by the app's normal sign-in flow. Never paste access tokens, refresh tokens, passwords, service-role keys, or Authorization headers into ChatGPT, GitHub, screenshots, or issue comments.

For each deployed protected function, prepare function-specific valid request bodies from its documented contract before execution. Do not guess payloads.

| Identity | Positive case | Negative cases |
|---|---|---|
| OWNER | Owner-authorized operation succeeds | Missing/invalid/expired token; attempt to impersonate another role; forbidden malformed input |
| ADMIN | Only explicitly granted admin scopes succeed | Owner-only governance action; ungranted scope; member/other-tenant boundary |
| MEMBER | Member's own permitted dashboard/read action succeeds | Owner/admin operation; privileged write; another member's data |

Cross-role matrix:
- OWNER token against ADMIN-only and MEMBER-only operations: deny unless explicitly authorized by the function contract.
- ADMIN token against OWNER-only operations: deny.
- MEMBER token against ADMIN/OWNER operations: deny.
- All roles: missing, malformed, expired/revoked, wrong-project/audience, and tampered tokens must be rejected.

Record only: role label (not email), function slug/version, request method/path, expected status, actual status, request ID, UTC timestamp, and pass/fail. Redact all credentials and personal data.

A test is PASS only when the real request response matches the expected authorization outcome. A function's `verify_jwt: true` setting alone is not a runtime test.

## B. Free-tier database export

Use an OWNER-controlled machine with Supabase CLI installed and authenticated. Check the installed CLI syntax first:

```sh
supabase --version
supabase db dump --help
```

Use the documented CLI command/options for the installed version to export the target project's schema and any required data. Keep the database connection string in a local environment variable or secure prompt; never place it in shell history, source files, or Git.

After export:
- Confirm the dump file exists and is non-empty.
- Calculate and record SHA-256, file size, UTC timestamp, and CLI version.
- Encrypt the dump before copying it off-device/off-site.
- Store encryption keys separately from the backup.
- Add dump/archive files to local Git ignore rules; never commit them.

## C. Restore drill without paid Supabase resources

A genuine Supabase-hosted restore drill needs a separate writable database target. The quoted Supabase development branch costs USD 0.01344/hour, so it is excluded under the zero-cost requirement. Do not restore over the live project.

No zero-cost Supabase-hosted restore target is currently provisioned. Until an independently available free PostgreSQL-compatible test target is confirmed, the restore drill remains BLOCKED (not PASS).

If a suitable free local PostgreSQL installation is already available, a local restore can validate dump readability and much of the schema/data restoration process, but it is not proof of Supabase platform backup recovery. Verify extensions, roles, grants, RLS, auth/storage dependencies, migration history, critical row counts, and application smoke tests separately.

## D. Release gates

- Login Release remains OFF until OWNER/ADMIN/MEMBER positive and negative runtime tests all pass.
- Wallet and Payment remain OFF.
- Do not modify the old Production project.
- Do not create paid Supabase branches/projects or upgrade the organization.
- Do not run in-place restore on the live project.
- Do not change Auth users, passwords, role assignments, RLS, grants, migrations, or production data as part of this drill.

## Current result

- JWT configuration/static check: VERIFIED.
- OWNER runtime JWT test: PENDING.
- ADMIN runtime JWT test: PENDING.
- MEMBER runtime JWT test: PENDING.
- Database export: PENDING OWNER-controlled CLI execution.
- Restore drill: BLOCKED pending a safe separate free target.
