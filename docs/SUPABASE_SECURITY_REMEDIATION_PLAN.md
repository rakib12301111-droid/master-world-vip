# Supabase Security Remediation Plan

**Status:** Plan only — no Production database, Auth, RLS, Edge Function, or project settings have been changed.  
**Audit date:** 2026-12-10  
**Audited project:** `MASTER-WORLD-VIP` (`lztbbrzeuyjkuiyzrsxp`, `ap-south-1`)  
**Target project:** `arjgfuerunsxkonfkord` — access unavailable to the connected Supabase identity at audit time.

## Governance and release gates

- OWNER retains organization/project ownership, billing, secrets, production access, and final approval.
- ChatGPT may perform read-only audits and prepare code/documentation changes. Production writes require explicit OWNER approval.
- No password, access token, service-role key, or secret may be copied into chat, source control, or client code.
- Keep Login Release, Wallet, Payments, and Referral Rewards disabled until their independent verification gates pass.
- Do not delete, pause, transfer, or repurpose the old project as part of this remediation.
- A remediation is complete only after a post-change audit and negative/positive behavior tests demonstrate the intended access boundaries.

## Evidence from the old-project audit

- Four public tables were reported; RLS was enabled on all four: `profiles`, `update_modules`, `update_releases`, `update_events`.
- The connector reported three Auth users and three identities; zero Storage buckets.
- Published-only SELECT policies exist on `update_modules` and `update_releases`.
- `profiles` has owner-row SELECT/INSERT/UPDATE policies using `auth.uid() = id`.
- `update_events` has RLS enabled and no policies (therefore client roles are denied by default unless another privileged path is used).
- Two enabled AFTER INSERT triggers on `auth.users` both insert into `public.profiles`: `handle_new_user()` and `create_profile_for_new_user()`. Both functions have equivalent insert logic and `ON CONFLICT (id) DO NOTHING`.
- `create_profile_for_new_user()` is SECURITY DEFINER and its ACL showed EXECUTE for PUBLIC, `anon`, and `authenticated`; its function body uses an empty search_path and fully-qualified `public.profiles`.
- `handle_new_user()` is SECURITY DEFINER; its ACL showed EXECUTE for `postgres` and `service_role`.
- Security findings: executable SECURITY DEFINER function exposed to anon/authenticated; Leaked Password Protection disabled; `update_events` has no RLS policies.
- Performance findings: six unused-index notices. No health issues were returned.
- Migration-list connector response was empty; this is not proof that repository migration files or all database history are absent.

## Remediation plan — ordered, minimal-diff

### 1. SECURITY DEFINER execution exposure — priority: high

**Finding:** `public.create_profile_for_new_user()` is SECURITY DEFINER and executable by PUBLIC, `anon`, and `authenticated`.

**Before changing anything**
1. Capture current function definition, owner, ACL, trigger attachment, dependencies, and a restorable schema snapshot.
2. Confirm the function is only intended to run as an `auth.users` trigger and that no application, RPC, or external integration directly calls it.
3. Confirm trigger execution remains functional after restricting direct client EXECUTE privileges.

**Proposed correction**
- Remove direct EXECUTE grants for PUBLIC, `anon`, and `authenticated` from this trigger-only function; retain only the minimum trusted administrative/service grants required by the deployment model.
- Do not change the function body unless a separate code review identifies a concrete defect.
- Verify the trigger can still create a profile during a controlled test signup and that clients cannot invoke the function as an RPC.

**Acceptance tests**
- Anonymous and authenticated direct invocation is denied.
- A newly created Auth user receives exactly one profile row.
- Existing profile rows and sign-in flows remain intact.
- Post-change security advisor no longer reports the exposed function.

### 2. Duplicate Auth profile triggers — priority: high

**Finding:** Both `on_auth_user_created` and `on_auth_user_created_profile` invoke equivalent profile-insert trigger functions.

**Proposed correction**
- Determine which trigger is the canonical application path from repository migrations and release history.
- In a disposable project, disable/remove only the redundant trigger and its now-unused function after dependency checks.
- Never remove both triggers or change Auth hooks directly in Production without successful disposable testing and OWNER approval.

**Acceptance tests**
- New-user signup creates one profile row.
- Duplicate signup/transaction retry remains safe.
- OWNER, ADMIN, and MEMBER login and role mapping are unchanged.
- Rollback can restore the prior trigger/function definitions.

### 3. Leaked Password Protection — priority: high

**Finding:** Supabase Auth Leaked Password Protection is disabled.

**Proposed correction**
- OWNER reviews and enables the Auth password-security setting in the correct project.
- Confirm supported plan/feature availability before enabling.
- Test password update and recovery behavior without exposing or collecting passwords in logs or chat.

**Acceptance tests**
- Auth rejects known compromised passwords where supported.
- Valid password update/recovery works.
- No existing user is forcibly logged out or has credentials changed as part of this setting change.

### 4. `update_events` RLS has no policies — priority: medium / intent-dependent

**Finding:** RLS is enabled and there are no policies.

**Interpretation:** This is fail-closed for ordinary client roles, not automatically a vulnerability.

**Proposed correction**
- First document the intended event readers/writers and whether access is service-role-only.
- If private audit/event data is intended, retain zero client policies and verify service-side access is narrowly scoped.
- If client access is required, add only narrowly scoped policies after owner/actor semantics and data sensitivity are confirmed. Never add a broad `USING (true)` policy.

**Acceptance tests**
- Anonymous and unrelated authenticated users cannot read or mutate event rows.
- Only the intended trusted path can write events.
- Any approved read path exposes only the minimum required fields/rows.

### 5. Six unused-index notices — priority: low

**Finding:** Advisor reported six indexes as unused.

**Proposed correction**
- Do not drop indexes based only on the advisor snapshot.
- Review query plans, workload history, constraints, foreign-key support, and deployment duration.
- Consider removal only in a tested migration after proving an index is not constraint-critical and measuring write/read impact.

### 6. Edge Function review — priority: medium, separate audit

- Review each function's caller model, JWT verification, webhook signature verification, authorization, rate limits, input validation, and secret use.
- `verify_jwt = false` alone is not proof of a vulnerability; public webhooks may require a separate signature or provider verification.
- Do not change function settings or secrets until each endpoint's contract and callers are verified.

## New-project access recovery and parity audit

The connected Supabase identities currently expose the old Production project through the `MASTER WORLD VIP` link. The `Primary` link lists no projects, and direct access to target ref `arjgfuerunsxkonfkord` returns a permission error.

When OWNER access is restored for the target project:
1. Verify the exact project ref, organization, region, status, and OWNER membership.
2. Run the same read-only audit: tables/columns/constraints, RLS policies, functions/triggers/ACLs, migrations, extensions, Auth configuration and user counts (metadata only), Storage buckets/policies, Edge Functions/configuration, security/performance/health advisors, and relevant grants.
3. Compare old and new schemas, role model, policies, Auth settings, functions, and migrations. Do not copy Auth users/password hashes or secrets into reports.
4. Produce a parity/gap matrix and migration/rollback plan before any data or schema write.
5. Verify OWNER governance, ADMIN scoped permissions, MEMBER isolation, and positive/negative cross-role tests.
6. Keep production release switches OFF until all gates pass.

## OWNER approval and rollback checklist

- [ ] OWNER confirms target project access and intended project ownership.
- [ ] Backup/export and restore test completed before any production DDL or Auth setting change.
- [ ] Disposable-project tests pass for every proposed SQL/trigger change.
- [ ] Migration ordering and rollback scripts reviewed.
- [ ] OWNER explicitly approves the exact production change set.
- [ ] Apply one minimal change at a time with audit logging.
- [ ] Re-run security, performance, health, RLS, Auth, and role-isolation tests.
- [ ] Roll back immediately if signup, profile creation, role boundaries, or application behavior regresses.
- [ ] Keep Login, Wallet, Payments, and Referral release switches OFF until separate release approval.

## References

- [Supabase Database Linter: SECURITY DEFINER executable by anon](https://supabase.com/docs/guides/database/database-linter?lint=0028_anon_security_definer_function_executable)
- [Supabase Database Linter: SECURITY DEFINER executable by authenticated](https://supabase.com/docs/guides/database/database-linter?lint=0029_authenticated_security_definer_function_executable)
- [Supabase Auth password strength and leaked-password protection](https://supabase.com/docs/guides/auth/password-security#password-strength-and-leaked-password-protection)
- [Supabase Database Linter: RLS enabled with no policy](https://supabase.com/docs/guides/database/database-linter?lint=0008_rls_enabled_no_policy)
