# PR #116 — Frontend ও Edge Function Dependency Audit (বাংলা)

**Target:** NEW Supabase project `arjgfuerunsxkonfkord`  
**PR:** #116 — merged into GitHub main by the repository owner; its SQL remains a proposal file and was not applied to Supabase.

## Audit result
- GitHub code search across the repository's default branch found the four exact function names only in their defining NEW-project SQL migrations; no indexed frontend or Edge Function call site was returned.
- Direct source inspection of `www/admin-dashboard.js`, `www/member-dashboard.js`, `www/index.html`, `index.ts`, and selected Supabase Edge Function entry points found no direct reference to:
  - `current_admin_permission_scopes()`
  - `owner_list_admin_permission_scopes()`
  - `owner_manage_admin_permission_scope(...)`
  - `set_designated_free_admin(...)`
- The current Admin Dashboard instead calls `get_my_admin_access`, `admin_project_automation_overview`, and (OWNER panel) `owner_get_verified_profit_summary`. These are distinct RPCs and do not establish dependency on the four functions above.
- The four audited functions are defined in the migrations; the original historical ACL hardening migration `20261210212310_security_definer_acl_hardening.sql` is only an empty version marker in this repository snapshot. Therefore repository history alone cannot fully reconstruct the live ACL change sequence.
- Exact-name absence is not absolute proof that no external/deployed client, dynamic RPC name, older app bundle, or unindexed code path calls them.

## Permission decision
**Do not remove authenticated EXECUTE in this update.** Although no direct call sites were found in the checked repository sources, the function migration deliberately grants authenticated EXECUTE and a complete deployed-client/external integration inventory is unavailable. This avoids breaking OWNER configuration or ADMIN scope checks unexpectedly.

Next safe step is a dedicated acceptance check against the actual deployed app bundle and real authenticated OWNER/ADMIN/MEMBER sessions in a disposable environment, plus dependency confirmation for any external client. Only after those checks can a narrower ACL change be proposed. No permission change was made.

## Failure audit
- Initial run [48857102590](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48857102590) **FAILED** only at the disposable test step.
- PostgreSQL log shows the assertion `Unexpected return value`. The test incorrectly expected `set_designated_free_admin(...)` to return NULL, but that function returns `void`; this was a test assertion defect, not a production database failure.
- Test was corrected to invoke the void-returning function with `PERFORM`.
- Follow-up run [48857292419](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48857292419) **SUCCESS**.
- Current PR head check [48857451190](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48857451190) **SUCCESS**.

## Safety
PR #116 was merged into GitHub main, but the SQL file is under `supabase/proposals/`, not the active migration directory; no Production SQL, migration, or ACL write was executed. No Login Release, Worker Runtime, Wallet, or Payment setting was changed. Follow-up audit report is in Draft PR #117.
