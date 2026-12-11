# Security Advisor Verification Plan (Disposable Only)

Status: verification plan prepared; no production permissions, migrations, Auth settings, or release flags changed.

## Guardrails
- Run the executable checks only against the disposable local Supabase stack started by CI.
- Never point `API_URL`, `DB_URL`, or credentials at the production project.
- Do not revoke EXECUTE from any of the four OWNER/ADMIN permission RPCs in production.
- Keep Login Release OFF; Wallet, Payment, and Worker Runtime remain OFF.
- A passing local test is not a substitute for real production OWNER/ADMIN/MEMBER session tests.

## 1. SECURITY DEFINER RPC dependency and authorization tests
Functions in scope:
- `public.current_admin_permission_scopes()`
- `public.owner_list_admin_permission_scopes()`
- `public.owner_manage_admin_permission_scope(uuid,text,boolean)`
- `public.set_designated_free_admin(uuid,bigint,uuid)`

Required disposable matrix:
- OWNER: current scopes returns `["*"]`; may list scopes; may grant and revoke one allow-listed scope for an existing ADMIN; may set the designated free ADMIN with a positive quota.
- ADMIN: sees only its own granted scopes; cannot list all ADMIN scopes, change another ADMIN's scopes, or designate a free ADMIN.
- MEMBER: receives no ADMIN scopes and cannot call OWNER management RPCs.
- Unmapped authenticated user: receives no scopes and cannot perform OWNER operations.
- Anonymous caller: cannot execute these privileged functions.
- Negative cases: mismatched actor UUID, unknown scope code, nonexistent/non-ADMIN target, null inputs, and non-positive quota must fail.
- Verify the disposable database reflects the expected scope and designated-admin changes after each positive OWNER call.

Do not revoke EXECUTE or change SECURITY DEFINER/INVOKER status based only on the Advisor warning. First review the function body, JWT identity checks, call sites, UI dependencies, and these role tests.

## 2. RLS Enabled / No Policy Advisor
For each reported table:
- Confirm RLS is enabled.
- Inspect table grants for `anon` and `authenticated` separately from RLS policies.
- Confirm whether the table is intentionally server-only (no direct client grants) or requires a narrowly scoped policy.
- Exercise allowed and denied reads/writes as anon, OWNER, ADMIN, and MEMBER in Disposable.
- Do not add blanket policies. Do not assume RLS enabled with no policy is a vulnerability when the API roles have no table privileges; treat it as defense-in-depth / an Advisor informational item until dependencies are mapped.
- Keep the private release-control table inaccessible to anon/authenticated.

## 3. Password Protection / direct Auth API
- Test Login UI and protected Edge Function gates independently from Supabase Auth password sign-in.
- In Disposable, call the password-token endpoint with disposable accounts while Login Release is OFF. Record whether Auth issues a JWT, then verify protected application routes still reject access (HTTP 423).
- This test is expected to demonstrate the architecture boundary: an application release flag does not, by itself, disable token issuance by the underlying Supabase Auth endpoint.
- Review configured minimum password length/complexity and rate limits.
- Leaked-password protection requires a supported Supabase plan/setting. Current production Advisor says it is disabled; do not claim this check passes or attempt a paid upgrade. When available, test a known compromised test password only in a disposable Auth environment; never use a real user's password.

## Production-only evidence still required
- OWNER, ADMIN, MEMBER each sign in using their own real session, followed by positive and negative role tests; do not collect passwords or session tokens in chat.
- Verify Supabase Auth direct token behavior separately from app route access.
- Re-run Security Advisors and review remediation dependencies before proposing any production permission/config change.

## Completion criteria
- Disposable test script passes in CI.
- No production write has been performed.
- Security status remains **NOT FULL PASS** until production-session tests and the outstanding Advisor dependency review are complete.
