# MASTER WORLD VIP — GitHub-only update record (30 November 2026)

## Scope
Target project: `MASTER-WORLD-VIP-NEW` (`arjgfuerunsxkonfkord`).
Repository: `rakib12301111-droid/master-world-vip`.
Branch: `clean-rebuild-master-world-vip`.

This record covers source-level work only. Supabase Connector access is unavailable, so no live database, Auth, Edge Function deployment, migration execution, or runtime permission test was performed.

## Changes made
1. `supabase/functions/role-gate/index.ts`
   - Replaced floating `@supabase/supabase-js@2` dependency with exact release `@supabase/supabase-js@2.120.0`.
   - Commit: `f93858fe915839fc462812daebdd44038b5d0697`.
2. `tests/auth-security-source-check.mjs`
   - Added assertions that the SDK remains pinned to `2.120.0` and does not regress to a floating major version.
   - Commit: `359f129f1ac822b7048e4d0a4ef05f10641a73c7`.

## Existing safeguards rechecked from repository source
- Target project ref in `supabase/config.toml` is `arjgfuerunsxkonfkord`.
- Existing migration `20261130120000_secure_role_auth_foundation.sql` is source-only and explicitly marked NOT APPLIED.
- `public.user_roles` is designed for server-only role lookup; client grants and client policies are absent in the migration source.
- Role-gate validates the caller JWT before reading that caller's role.
- OWNER, ADMIN, MEMBER pages and password recovery/update submit controls remain disabled; release flag remains false.
- Existing static Auth/RBAC checks cover role enum, RLS, profile ownership, JWT ordering, fixed CORS origin, no-store, privileged-key exclusion, and role-page mappings.

## Verification status
- Auth Security Source Checks passed against commit `359f129f1ac822b7048e4d0a4ef05f10641a73c7`; run [46479499997](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46479499997), job `source-security`, all steps successful.
- Previous expanded Auth/RBAC static check passed: run [46423797663](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46423797663).
- Previous Supabase config validation passed: run [46420831059](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46420831059).
- The repository's `supabase-postgres-preflight.yml` is read-only and requires the dedicated `NEW_SUPABASE_DB_URL` secret; it does not apply migrations or deploy functions. No deployment workflow is currently present in the inspected workflow directory.

## Blocked live steps — do not mark complete
1. Read-only confirmation that the target Supabase project is accessible.
2. Check remote PostgreSQL version and current migration history.
3. Review/apply migration only after a verified backup and explicit approval.
4. Provision the three Auth users, assign verified UUID-to-role rows, and deploy `role-gate`.
5. Run positive and negative live login/RLS/role-isolation tests.

## Next execution gate — 1 December 2026

The user has again requested completion of Database Migration, OWNER/ADMIN/MEMBER Auth, Edge Function deployment, and real login/permission tests through GitHub updates. This request is recorded; it does not establish credentials, live project access, backup evidence, or authorization to bypass production safety gates.

### Exact verified position
- Auth Security Source Checks: PASS, run [46479499997](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46479499997).
- Target ref configured in source: `arjgfuerunsxkonfkord`.
- The read-only PostgreSQL preflight requires GitHub Actions secret `NEW_SUPABASE_DB_URL`. GitHub connector cannot reveal or validate secret values. No successful live preflight result is evidenced.
- The migration `20261130120000_secure_role_auth_foundation.sql` remains NOT APPLIED.
- No successful live Auth account creation, `role-gate` deployment, or runtime login/permission test is evidenced.
- No deployment workflow was present in the inspected workflow directory.
- OWNER/ADMIN/MEMBER login/release controls remain disabled.

### Required execution order
1. Configure the dedicated Session Pooler URI for target ref `arjgfuerunsxkonfkord` as GitHub Actions secret `NEW_SUPABASE_DB_URL`; run the existing read-only preflight and inspect its result.
2. Verify remote PostgreSQL version, target identity, migration history, and recoverable backup/restore evidence.
3. Review the exact migration diff and obtain explicit owner approval before applying it.
4. Deploy `role-gate` only after target identity and protected deployment credentials are verified.
5. Create OWNER, ADMIN, MEMBER Auth users through a controlled server-side process; map roles only to verified Auth UUIDs.
6. Test each login, cross-role denial, RLS row isolation, and privileged-action denial. Enable release controls only after all tests pass.

### Stop conditions
If the secret is absent/invalid, target identity mismatches, backup/restore evidence is absent, migration history is unclear, deployment credentials are unavailable, or any security test fails: STOP. Do not apply migrations, deploy, create production users, or enable login. Never put database passwords, service-role keys, or access tokens in source files, browser code, chat, or logs.

**Status as of 1 December 2026: SOURCE SECURITY CHECKS PASS; LIVE DATABASE/AUTH/DEPLOYMENT/LOGIN TESTS NOT VERIFIED; LOGIN DISABLED.**

## Release decision
**CLOSED pending live verification and explicit approval.** Do not enable login or password recovery/update controls. Do not apply migrations or deploy functions until live target-project identity and state are verified and the required approval gates pass.


## Live read-only preflight evidence — 1 December 2026
- Workflow updated to inspect migration history using read-only PostgreSQL transactions; workflow source commit: `c4bc03632032344970ddbd7780d4599159a0cab8`.
- Run [46480670834](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46480670834) confirmed the dedicated `NEW_SUPABASE_DB_URL` secret is present, its target identity matches project `arjgfuerunsxkonfkord`, the Session Pooler connection succeeds, remote PostgreSQL is `17.12`, and major version 17 matches `supabase/config.toml`.
- Extended read-only run [46481097095](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46481097095) completed successfully. It again confirmed PostgreSQL `17.12` and target identity, but reported that `supabase_migrations.schema_migrations` does not exist. Therefore migration history is **not confirmed**; do not interpret the missing table as proof that the database has no schema changes.
- Both runs were read-only. No migration was applied and no Edge Function or Auth user was created.
- Backup/restore evidence has not been obtained. This remains a hard stop before any production migration.
- The current database connection secret was validated without printing or exposing its value.

### Next blockers before migration approval
1. Establish the actual remote schema/migration baseline because the standard Supabase migration-history table is absent.
2. Obtain and verify a recoverable backup/restore point for this exact target project.
3. Review the migration diff against the actual remote schema and only then request explicit production-apply approval.
4. After migration, separately provision Auth accounts, deploy the Edge Function with protected credentials, and run real permission tests.

**Updated status: TARGET DATABASE CONNECTION PASS; POSTGRESQL VERSION PASS (17.12); MIGRATION HISTORY UNKNOWN; BACKUP/RESTORE NOT VERIFIED; MIGRATION NOT APPLIED; AUTH/EDGE DEPLOY/LOGIN TESTS NOT DONE; LOGIN DISABLED.**


## নতুন Project — Remote Schema ও Backup/Restore যাচাই (১ ডিসেম্বর ২০২৬)

### Remote Schema Baseline
- নতুন read-only workflow যোগ: `.github/workflows/new-supabase-remote-schema-baseline.yml`।
- Run [46482895022](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46482895022) সফল; artifact: `new-supabase-remote-schema-baseline` (artifact ID `15407274401`, মেয়াদ ১৪ ডিসেম্বর ২০২৬ পর্যন্ত)।
- Target identity PASS; PostgreSQL `17.12`; database size প্রায় `11 MB`।
- বর্তমান catalog snapshot-এ `public` schema-তে কোনো application relation/table এবং কোনো RLS policy পাওয়া যায়নি। এটি প্রমাণ করে না যে পুরো database-এ কোনো schema নেই; Auth, Realtime, Storage ও Vault-এর platform-managed objects আছে।
- Platform migration-history tables পাওয়া গেছে: `auth.schema_migrations`, `realtime.schema_migrations`, `storage.migrations`। আগের workflow শুধু `supabase_migrations.schema_migrations` খুঁজেছিল; তাই তার অনুপস্থিতি থেকে migration history নেই বলা ভুল হতো।
- প্রথম baseline artifact-এ platform migration version list সংগ্রহ করা হয়নি। নতুন workflow update-এ Auth/Realtime/Storage migration version list capture যুক্ত করা হয়েছে; updated run-এর ফল এখনো যাচাই করা হয়নি।
- Schema baseline workflow commit (main): `f76936d6d3c7c6bef29dd642df862b19d303baf7`; clean branch sync: `d1620bef31f0ff52f51c4083d6b087ee3bb730af`।

### Encrypted Backup / Restore Test
- নতুন manual backup workflow যোগ: `.github/workflows/new-supabase-encrypted-backup-restore.yml`।
- Run [46483092048](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46483092048) ব্যর্থ; artifact তৈরি হয়নি।
- Log review-এ নিশ্চিত: target identity ও backup passphrase validation PASS; Supabase CLI দিয়ে roles/schema/data dump-এর তিনটি export এবং AES-256-CBC encrypted archive তৈরি PASS।
- Restore step-এর checksum manifest-এ dump files-এর পুরোনো absolute runner path লেখা ছিল। Extract করার পর সেই path আর মেলে না; ফলে checksum verification-এ restore step থেমেছে। এটি backup export failure নয়, workflow path bug।
- Fix: checksum manifest এখন backup directory-এর ভিতর থেকে relative file names দিয়ে তৈরি হবে। Workflow-তে push-triggered validation-ও যুক্ত করা হয়েছে।
- Fix commit (main): `a64562aac1317f6f9be5cafaad55decb39ccd431`; clean branch sync: `5e1364c14cfc5205b7a8426dec83a9d0ccd93d63`।
- Failed run-এ কোনো artifact আপলোড হয়নি; তাই এখনো recoverable off-runner backup বা successful restore প্রমাণ নেই। সংশোধিত workflow-এর নতুন সফল run এবং encrypted artifact আবশ্যক।

### Safety status — unchanged
- Production migration: NOT APPLIED.
- OWNER/ADMIN/MEMBER Auth provisioning: NOT DONE.
- Edge Function deployment: NOT DONE.
- Real login/permission tests: NOT DONE.
- Login remains DISABLED.
- পরবর্তী কাজ: updated schema workflow-এর migration-version report এবং corrected backup workflow-এর complete encrypted backup + isolated restore run যাচাই। এরপর actual schema baseline/migration diff review; তারপরই পৃথক approval gate বিবেচনা করা যাবে।
- পুরোনো default-branch backup workflow ব্যবহার করা হয়নি, কারণ সেটি legacy project ref `lztbbrzeuyjkuiyzrsxp`-এর দিকে linked; নতুন Project `arjgfuerunsxkonfkord`-এর জন্য hard-coded target identity guard ছাড়া সেটি চালানো নিরাপদ নয়।

**বর্তমান সিদ্ধান্ত: SCHEMA CATALOG SNAPSHOT PASS; PLATFORM MIGRATION VERSION LIST PENDING; BACKUP EXPORT + ENCRYPTION PASS; RESTORE TEST FAIL (CHECKSUM PATH BUG, FIX COMMITTED); RECOVERABLE BACKUP NOT YET VERIFIED; PRODUCTION MIGRATION/AUTH/DEPLOY/LOGIN TESTS BLOCKED.**
