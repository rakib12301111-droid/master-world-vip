# Auth Release Guard — run verification and correction (1 December 2026)

## Run #1 — failed, diagnosed
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46608202434
- Commit: `6cede44d2a31a41316621939a818205dc309cbc2`
- Result: 3 passed, 1 failed.
- Cause: the static test expected the role allowlist to have no whitespace, but the existing TypeScript source correctly formats it as `["OWNER", "ADMIN", "MEMBER"]`. This was a test-regex false negative, not a runtime application failure.

## Correction
- Updated `tests/auth-release-guard.test.mjs` to accept harmless formatting whitespace around the three role strings.
- Correction commit: `3f57af42361ff0ee89103d837f372ebe7e7fc41c`.

## Run #2 — passed
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46608452547
- Commit: `3f57af42361ff0ee89103d837f372ebe7e7fc41c`
- Job: `auth-release-guard`
- Result: SUCCESS; all 4 static checks passed.

## What this proves / does not prove
- Proves the checked source has login release disabled, browser auth code does not include service-role credentials, role-gate source validates the bearer token before role lookup, and dashboard source checks the exact expected role.
- Does NOT prove live Supabase Auth, deployed Edge Function behavior, real account login, MEMBER invitation delivery, database permission isolation, or the full three-role positive/negative acceptance suite.

## Remaining blockers (unchanged)
- MEMBER invitation and role mapping still await resolution of Auth email HTTP 429.
- OWNER/ADMIN/MEMBER mailbox acceptance and user-controlled password setup have not been independently verified.
- Full live three-role acceptance tests remain NOT RUN.
- Production login remains disabled (`anonKey` blank; `authReleaseEnabled: false`).
- Customer Order, 24/7 Worker, Wallet and Payment backends remain pending.
- No production migration, invite retry, password change, or login release toggle was performed.
