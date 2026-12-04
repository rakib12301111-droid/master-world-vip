# MASTER WORLD VIP — পুরোনো কাজ ও Clean Rebuild একীভূতকরণ

সর্বশেষ নথিভুক্ত যাচাই: ২০২৬-১২-০৪
Target branch: `clean-rebuild-master-world-vip`
Target Supabase project ref: `arjgfuerunsxkonfkord`

## সংরক্ষণ নীতি
- Legacy `main` branch-কে অপরিবর্তিত reference হিসেবে রাখতে হবে।
- Clean rebuild branch-ই নতুন app-এর implementation target।
- Legacy login page বা workflow সরাসরি copy/merge করা যাবে না; আগে dependency, redirect, schema ও role model review করতে হবে।
- Legacy production Supabase project `lztbbrzeuyjkuiyzrsxp`-এ কোনো পরিবর্তন নয়।
- Old staging project `awatzrapqrteybgspqlq` নতুন কাজের target নয়।
- Production migration, live role mutation, wallet/payment operation বা irreversible service change-এর আগে পৃথক অনুমোদন আবশ্যক। Production migration approval phrase: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
- Login release stays disabled until all required live positive and negative tests pass.

## Evidence-backed baseline
1. OWNER, ADMIN, MEMBER Auth accounts were found in the latest available identity audit.
2. All three role mappings were reported OK.
3. OWNER: email confirmed, password credential exists, successful sign-in recorded in the identity audit.
4. ADMIN and MEMBER: email confirmation pending, password credential absent, successful sign-in not recorded in that audit.
5. The identity audit is historical (2026-12-02); it must not be represented as a fresh 2026-12-04 live test.
6. Current app source has `authReleaseEnabled: false`; login release must remain OFF.
7. Role Gate inventory presence is not proof of deployed source equivalence or complete authorization.
8. Role Gate source resolves a role from `user_roles`; Owner-granted ADMIN permission scopes still require server-side implementation and positive/negative tests.
9. Historical Auth Config diagnostic: fallback token GET returned HTTP 200; new dedicated token GET returned HTTP 403. This is an API access issue separate from the app's redirect/identity blockers.
10. Historical redirect diagnostic showed a SITE_URL/path and recovery allowlist/callback mismatch. Re-read current Auth config before proposing a change.
11. The provisioning workflow run referenced in the audit stopped before sending invitations because `NEW_APP_AUTH_REDIRECT_URL` was missing. This does not prove no other invitation was ever sent.
12. Supabase connector links did not expose target project; GitHub Actions had previously reached the target DB for limited read-only checks. These are separate access paths.

## Dependency-ordered work plan
### A. Preserve and map
- Preserve legacy role matrix and auth test plan under `docs/legacy-reference/`.
- Build a file-level source map between legacy login and clean-rebuild auth modules.
- Do not merge divergent branches wholesale.

### B. Align auth redirects
- Read current target Auth config and all app callback URLs.
- Define one consistent Site URL, allowed redirect list, invitation callback, recovery callback and password-update callback.
- Validate on non-production first; no live Auth Config write without explicit approval.

### C. Complete account setup
- Keep existing Auth users and role rows; do not recreate them.
- ADMIN and MEMBER must complete their own email confirmation and password setup through secure invite/recovery links.
- Never request or store passwords, OTPs or recovery tokens in chat.

### D. Implement ADMIN permission scopes
- Define explicit Owner-grantable capabilities and default deny.
- Enforce scopes server-side in Edge Functions/RPC/RLS; never rely on hidden UI controls.
- Test Owner-only, allowed Admin-scope, denied Admin-scope and Member access on disposable PostgreSQL/non-production.

### E. Runtime integration and release gate
- Verify Role Gate deployed source and environment/CORS configuration.
- Integrate OWNER/ADMIN/MEMBER dashboards with authenticated server APIs.
- Run all AUTH, ROLE, ACL, RLS and audit cases from `docs/legacy-reference/AUTH_TEST_PLAN_BN.md`.
- Only enable login after evidence-backed PASS for all critical cases.

## Status vocabulary
- PASS: direct run/log/source evidence for the exact target and commit.
- BLOCKED: a specific dependency prevents the next test/action.
- PENDING: not yet executed or no evidence.
- HOLD: protected live action not authorized.
- Never convert a historical PASS into a current PASS without revalidation.

## Current release status
- Login Release: HOLD / OFF.
- ADMIN/MEMBER interactive login: PENDING account setup.
- ADMIN scoped authorization: PENDING implementation and tests.
- Auth redirect alignment: BLOCKED pending current target config read and agreed callback set.
- Production migration or Auth Config changes: HOLD pending their required approval.
