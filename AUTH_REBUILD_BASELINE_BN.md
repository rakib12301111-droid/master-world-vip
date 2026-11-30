# OWNER / ADMIN / MEMBER — Clean Authentication Rebuild

**Started:** 2026-11-30  
**Branch:** `auth-rebuild-clean-start`  
**Target:** Staging project `awatzrapqrteybgspqlq` only  
**Production:** `lztbbrzeuyjkuiyzrsxp` — DO NOT TOUCH

## Reset decision

This branch is a clean, reversible starting point. The previous role setup notes, permission matrix, progress report, and fresh-login test workflow were removed from THIS BRANCH because the user asked to discard the previous login work and start again.

The default `main` branch has not been modified by this reset. Git history retains the previous commits. No repository, website, database, Auth user, secret, or production resource was deleted.

## Ground rules

1. Do not assume any previous OWNER, ADMIN, or MEMBER email, password, UID, role assignment, SQL migration, or test result is correct.
2. Do not delete existing Auth users or application data as part of this rebuild.
3. Do not change Production, Production secrets, or Production schema.
4. Do not run migrations or privileged mutations until the Staging project can be inspected and a reviewed implementation plan exists.
5. Never put passwords, OTPs, access tokens, service-role keys, or database credentials in GitHub files, logs, or chat.
6. Never authorize using client-editable `user_metadata`; role decisions must be enforced server-side using trusted claims or a protected role table.
7. A login success is not proof of authorization. Each role needs positive and negative permission tests, including cross-member data isolation.
8. Record evidence (commit, workflow run, sanitized result) before declaring any checkpoint complete.

## Rebuild sequence

### Checkpoint 0 — Access and inventory (BLOCKED)

- Confirm the connected Supabase integration can read Staging project metadata and schema.
- Inventory current Auth configuration, relevant tables, RLS policies, RPCs, Edge Functions, and frontend login/session code without changing data.
- Map the real deployed app and schema. Do not infer missing details from old handover notes.
- If access is denied, stop and report the exact permission blocker. Do not retry the same failed call repeatedly.

### Checkpoint 1 — Design from observed facts

- Define three distinct identities and least-privilege role capabilities from the actual product requirements.
- Define a trusted Owner bootstrap/recovery process.
- Define Admin's limited operational scope.
- Define Member self-service and strict own-row data access.
- Decide whether the existing schema can safely support the design; document gaps before coding.

### Checkpoint 2 — Implement on Staging

- Implement login/session handling and server-side role checks.
- Apply only reviewed Staging migrations.
- Keep secrets in the existing approved secret store.
- Add audit logging for privileged actions.

### Checkpoint 3 — Verify

- Test fresh login for OWNER, ADMIN, and MEMBER independently.
- Test allowed and denied routes/RPCs for each role.
- Test Member A cannot read or modify Member B's private rows.
- Test client role tampering and forged user IDs are denied.
- Run database security advisors and inspect relevant logs.
- Do not call the system complete unless every critical test passes.

## Current verified status

- [x] A separate clean-start branch exists.
- [x] Previous auth-specific setup/test documents and the previous fresh-login workflow were removed from this branch only.
- [x] Main branch and Production were not modified by this reset.
- [ ] Staging Supabase access and inventory.
- [ ] Fresh implementation.
- [ ] OWNER login and permission tests.
- [ ] ADMIN login and permission tests.
- [ ] MEMBER login and permission tests.
- [ ] Cross-member isolation and privilege-escalation tests.

## Current blocker

The connected Supabase integration previously returned **permission denied** for Staging project `awatzrapqrteybgspqlq`. The latest access check returned the same permission error. Until this is resolved, Auth accounts, schema, policies, and existing UIDs cannot be safely inspected. No account or database changes have been made.

**This document is a clean rebuild record, not a claim that the new login system is implemented or working.**


## 2026-11-30 — Initial source audit

- The existing public app source `www/index.html` still defaults its main Supabase client to the Production project ref `lztbbrzeuyjkuiyzrsxp`; the Staging project is separately hard-coded only for password recovery. Therefore the public app must not be used as a Staging login test until a dedicated, guarded Staging test path is implemented. The main branch was not changed.
- The existing RBAC migration defines `app_user_roles`, `get_my_admin_access()`, Owner-only role assignment and Owner-only audit access. Its bootstrap email is `r01609066610@gmail.com`. This is source-code evidence only; it does not prove the migration is applied or that the account exists in Staging.
- Existing Staging acceptance workflow `.github/workflows/validate-staging-supabase.yml` is manual-only and has high-impact steps: encrypted backup/restore, migration preview/apply, three Auth logins, role/RPC checks and Staging function deployment. It was inspected but NOT dispatched because live Staging access/secret readiness is unverified and the workflow can write to Staging.
- Existing synthetic RBAC SQL test uses disposable synthetic identities and transaction rollback. It is a useful test artifact, but it does not prove live Staging identity login or deployed RLS.
- The connected Supabase project lookup for Staging returned permission denied. No live Auth users, schema, migration history, or RLS policies could be inspected.
- Next safe step: restore read access to the existing Staging Supabase connection, inspect current Auth and database state, then prepare a narrow Staging-only repair and acceptance run. Do not reset passwords or delete accounts without confirmed account mapping and explicit approval.
