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
- New commits were written to `clean-rebuild-master-world-vip`.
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

The user has confirmed that work must continue through GitHub while the Supabase Connector is unavailable. This does not authorize a live database change or bypass the release gates.

### Current exact position
- Auth Security Source Checks: PASS, run [46479499997](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46479499997).
- Target ref configured in source: `arjgfuerunsxkonfkord`.
- The read-only PostgreSQL preflight requires GitHub Actions secret `NEW_SUPABASE_DB_URL`. Its value cannot be read or verified through GitHub's normal secrets interface. The workflow has not been confirmed against the live target database.
- No live migration, Auth user creation, Edge Function deployment, or runtime login/permission test is evidenced.
- Do not copy credentials into source files, workflow logs, chat, or browser code.

### Required order — do not skip
1. Owner adds/validates a dedicated Session Pooler connection for project `arjgfuerunsxkonfkord` as GitHub Actions secret `NEW_SUPABASE_DB_URL`; run only the existing read-only preflight first.
2. Confirm remote PostgreSQL version, target project identity, current migration history, and a recoverable backup/restore point.
3. Review the exact migration diff and obtain explicit owner approval before any migration apply. The current migration remains NOT APPLIED.
4. Deploy `role-gate` only after project identity and required deployment credentials are verified; keep privileged credentials in protected GitHub Environment secrets, never in client code or logs.
5. Create OWNER, ADMIN, MEMBER Auth users through a controlled server-side process; assign roles only to verified Auth UUIDs.
6. Test all three logins plus cross-role denial, RLS isolation, and privileged-action denial. Keep release/login controls disabled until every test passes.

### Stop conditions
If the dedicated database secret is missing/invalid, target identity mismatches, backup/restore evidence is absent, migration history is unclear, or any security test fails: STOP. Do not apply migrations, deploy, create production users, or enable login.

**Status remains: SOURCE SECURITY CHECKS PASS; LIVE PRODUCTION SETUP INCOMPLETE; LOGIN DISABLED.**
 
## Release decision
**CLOSED.** Do not enable login or password recovery/update controls. Do not apply migrations, deploy functions, alter secrets, or import legacy business modules until live target-project identity and state are verified and the required approval gates pass.
