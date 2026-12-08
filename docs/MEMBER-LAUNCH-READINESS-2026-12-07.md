# MASTER WORLD VIP — Member Launch Readiness & Completion Register
**Audit date:** 2026-12-07  
**Target:** New Supabase project `arjgfuerunsxkonfkord`  
**Production app:** https://master-world-vip-new.vercel.app  
**Production branch:** `clean-rebuild-master-world-vip`  
**Old production project:** `lztbbrzeuyjkuiyzrsxp` — do not modify.

## Executive decision
**Ordinary members are not yet cleared to start real work.** Static information/navigation modules are published in the latest READY Vercel production deployment, but authenticated member task assignment, submission, review, entitlement and payout are not proven end-to-end. Login Release remains OFF.

This register distinguishes source/CI success from live service acceptance. A READY deployment is not proof that every public URL rendered successfully, and a static dashboard is not a working member task system.

## Verified current state

| Area | Evidence / status | Decision |
|---|---|---|
| Latest Vercel production deployment | `dpl_9FC1hL6b29PHp5H1dvFkrmwrSuhk`, state READY, target production, commit `1d0fd7604b3440ebd6ae7149236644dd8fa51782`; alias includes `master-world-vip-new.vercel.app` | Deployment build READY; public render not independently verified in this audit |
| Vercel project flag | Project `live=false`; domain listed; password protection and SSO protection disabled | Do not change project flag blindly; investigate with Vercel support/docs if necessary |
| GitHub source/security + disposable PostgreSQL checks | Run [47690357864](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/47690357864), completed success | PASS for those CI jobs only; disposable DB, not production |
| Previous read-only Auth identity audit | Run [47407517491](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/47407517491), 2026-12-05 | Historical identity evidence only: each role had confirmed email, password credential, unique role mapping and one sign-in record |
| Role Gate deployment | Run [47690207962](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/47690207962), failed at Auth Config GET with missing `auth_config_read` | BLOCKED; Auth URL update, origin secret and Function deploy did not run |
| Frontend auth release switch | `app/shared/config.js`: `authReleaseEnabled: false` | OFF; keep OFF until gates pass |
| MEMBER login page | `app/member/index.html` has disabled submit button and release notice | Intentionally disabled |
| Role Gate source | `supabase/functions/role-gate/index.ts` verifies JWT user, reads trusted `user_roles`, and fetches ADMIN permission scopes | Source exists; deployed runtime and adversarial tests not proven |
| Static modules | Emergency directory, country directory, crisis information, Global News, Offline Workspace, Flood & River Watch, Explore Services catalogue, Update Center | Source/CI validation exists; do not imply provider APIs or live alerts are integrated |
| Old Production | No change made in this work | Preserve untouched |

## Immediate blocker — Supabase Management API permission
The current Role Gate workflow uses GitHub secret `NEW_SUPABASE_ACCESS_TOKEN`. The last attempt could read the public publishable API key but could not GET the new project's Auth configuration. Exact missing scope reported: `auth_config_read`.

Supabase scoped PAT permissions are fixed when a token is created. If the existing PAT lacks the required scope, create a replacement scoped to **MASTER-WORLD-VIP-NEW only**, then update the existing GitHub secret `NEW_SUPABASE_ACCESS_TOKEN` without pasting the token into chat.

Required least-privilege permissions for the current workflow:
- Auth Config: Read and write
- Project Settings: Read and write
- Edge Functions: Read and write
- Secrets: Read and write
- API Keys / API Key Secrets: Read only

After the secret is updated, run the existing Role Gate deployment workflow and inspect every step. Confirm:
1. Auth config GET succeeds.
2. Site URL and exact redirect allowlist are read back and correct.
3. Public signup remains disabled.
4. `APP_AUTH_ALLOWED_ORIGIN` is set to the new app origin.
5. `role-gate` Function deploy succeeds.
6. Function secrets contain the required Supabase URL/keys, without exposing secret values.
7. Browser client config remains publishable-key-only and `authReleaseEnabled: false`.

No login release should occur as part of this deployment.

## Required MEMBER launch gates

### A. Identity and authentication
- [ ] OWNER, ADMIN and MEMBER each sign in successfully using their own confirmed account.
- [ ] Expired/invalid token is rejected.
- [ ] Unconfirmed email is rejected where confirmation is required.
- [ ] Password recovery and update redirect return only to the new app.
- [ ] Logout clears the session; protected routes reject logged-out users.
- [ ] Session refresh and reload preserve the correct identity without role escalation.

### B. Role isolation — positive and negative tests
- [ ] OWNER reaches OWNER dashboard and OWNER-only actions.
- [ ] ADMIN reaches ADMIN dashboard and only explicitly granted scopes.
- [ ] ADMIN is denied every OWNER-only route, API and database action.
- [ ] MEMBER reaches MEMBER dashboard and cannot access ADMIN or OWNER routes, APIs, records or actions.
- [ ] A user cannot change their role through user-editable metadata or client-side requests.
- [ ] Direct API calls (not just hidden UI buttons) enforce the same permissions.
- [ ] Cross-user record access attempts are denied by database RLS/backend authorization.
- [ ] Missing, duplicate or conflicting role rows fail closed.

### C. Real member work backend
A member work system is not present merely because the catalogue lists “Work & Income”. Before members are invited to perform paid or consequential work, implement and test:
- [ ] Owner/Admin creates a task with clear scope, eligibility, deadline and review criteria.
- [ ] Task assignment is limited to eligible MEMBER accounts.
- [ ] Member can view only their own assigned tasks and permitted public tasks.
- [ ] Member can accept/decline, save draft, submit evidence and view status.
- [ ] Admin/Owner review, reject with reason, or approve submissions with audit trail.
- [ ] Duplicate submission, replay, unauthorized status changes and cross-member reads are blocked.
- [ ] Task status transitions are server-enforced and auditable.
- [ ] A test task completes end-to-end in a disposable/staging environment before production.

### D. Entitlements, earnings and payments
- [ ] Verify the exact work-entitlement policy and expiry behavior.
- [ ] Do not show artificial balances or estimated revenue as withdrawable money.
- [ ] Member earnings remain ৳0 until verified work/revenue is approved and recorded.
- [ ] Wallet ledger, settlement, refunds, reconciliation and payment provider sandbox tests are separate gates.
- [ ] No live payment, withdrawal, payout, subscription charge or referral cash reward until legal/provider onboarding, reconciliation and explicit production approval are complete.

### E. Production and device acceptance
- [ ] Verify public HTTP response and render of home, login, member, emergency, news, offline and update pages.
- [ ] Verify Vercel domain assignment and production alias after deploy.
- [ ] Android Chrome online/offline acceptance: cache pages, save/load/delete local draft, airplane-mode reopen.
- [ ] Backup/restore and rollback plan verified before any production schema change.

## Work completed in this release train
- Added official-source navigation modules for Bangladesh emergency services, country directory, crisis information, global news, offline workspace, and Bangladesh flood/river information.
- Added Explore Services catalogue and Update Center.
- Added source-security validation and disposable PostgreSQL test coverage; latest known push run 47690357864 is successful.
- Corrected Role Gate workflow to use the intended GitHub secret name `NEW_SUPABASE_ACCESS_TOKEN`.
- Documented the exact Auth Config permission blocker and kept login disabled.
- No production database migration, production Auth setting change, wallet/payment activation, referral payout, worker activation, or old-project modification was performed in this audit.

## Safe execution order
1. Replace the Supabase PAT scope only if needed and update the existing GitHub secret.
2. Deploy and read-back verify Role Gate/Auth configuration with signup disabled.
3. Run current read-only Auth audit.
4. Run positive/negative OWNER, ADMIN and MEMBER login/authorization tests.
5. Implement the task assignment/submission/review backend with RLS and disposable tests.
6. Run end-to-end member task acceptance using test data.
7. Verify production deploy and Android acceptance.
8. Only then consider Login Release. Wallet/payment and payouts remain separate later releases.

## Change-control record
- Do not modify old Production project.
- Do not expose PATs, service-role keys, database passwords or member credentials.
- Do not claim PASS without a run, log, query result or reproducible user-side acceptance evidence.
- Do not rerun already successful checks unless source or configuration changed.
- Keep Login Release OFF until all identity and role-isolation gates pass.
- Any production migration requires a reviewed migration plan, backup/restore evidence, and explicit approval immediately before execution.
