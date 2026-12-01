# Auth release guard test update — 1 December 2026

## Work completed
- Added `tests/auth-release-guard.test.mjs` with four Node.js built-in test cases.
- Added `.github/workflows/auth-release-guard-tests.yml` to run those checks on relevant auth/config/role-gate changes and by manual dispatch.
- The checks assert that the public login release remains disabled, browser code does not contain a service-role credential, the Edge Function validates the bearer token before role lookup, and the dashboard requires an exact role match before showing the workspace.
- No password, OTP, API key, database URL, or other secret was added to source.

## Evidence and limits
- Test source commit: `79eabe04a47b7ea462b6baf9101b04199dd1a3c6`.
- Workflow commit: `6cede44d2a31a41316621939a818205dc309cbc2`.
- Workflow URL: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/auth-release-guard-tests.yml
- The workflow run result has not yet been retrieved; therefore these checks are added but NOT YET marked PASS.
- These are static source guard tests only. They do not prove live Supabase Auth, invitation delivery, deployed Edge Function behavior, database authorization, or real OWNER/ADMIN/MEMBER login.

## Still blocked / not changed
- MEMBER invitation and role mapping remain unresolved after Supabase Auth email HTTP 429.
- OWNER/ADMIN mailbox acceptance and user-controlled password setup remain unverified.
- All three positive and cross-role negative login/permission tests remain NOT RUN.
- Login stays disabled in `app/shared/config.js` (`anonKey` blank and `authReleaseEnabled: false`).
- No production migration, Auth mutation, invite retry, secret change, or Pages publishing setting was changed.
- Customer Order, 24/7 Worker, Wallet and Payment services are still not implemented as live backend functions.

## Next action
1. Confirm the static guard workflow result in GitHub Actions.
2. Resolve Auth email delivery through configured custom SMTP or a confirmed quota reset; then invite MEMBER once.
3. Complete mailbox acceptance and self-service password setup, followed by isolated live role tests.
4. Keep production login locked until all required positive and negative tests pass.
5. Design and test order/payment/worker/wallet migrations in a disposable database before requesting any production migration approval.
