# MEMBER Worker Runtime — guarded acceptance plan

## Current release gates
- `authReleaseEnabled` must remain `false`.
- `workerRuntimeEnabled` must remain `false` until all checks below pass.
- No production job may be created for these tests. Use an isolated disposable test project and synthetic test identities/jobs only.
- Do not test by bypassing `role-gate`, `work-access-gate`, JWT verification, or OWNER permission controls.

## Negative authentication and authorization tests
1. No Authorization bearer token to `worker-claim` → HTTP 401; no lease created.
2. Expired/invalid MEMBER token → HTTP 401; no lease created.
3. Valid OWNER token → HTTP 403 from MEMBER-only claim/action; no lease created.
4. Valid ADMIN token → HTTP 403 from MEMBER-only claim/action; no lease created.
5. Valid MEMBER token without active, verified PAID entitlement → `work-access-gate` denies access; browser does not call claim. Directly calling `worker-claim` with the same token must independently return HTTP 403; no lease is created.
6. MEMBER token for a different assigned member's job → action rejected; no state change.
7. Logout/session user change during polling → runtime stops and no subsequent claim occurs.

## Positive tests (isolated disposable environment only)
1. Valid MEMBER JWT + correct `user_roles` mapping → role gate returns MEMBER and matching user ID.
2. Active PAID entitlement with payment reference, verification timestamp, valid date window, and remaining quota → work access returns allowed.
3. Synthetic job assigned to that same MEMBER and backed by a verified/settled test order → claim returns only that assigned job.
4. Heartbeat extends only the current unexpired lease; submit completes only the leased job; fail follows configured retry limits.
5. Re-run negative cross-role and cross-member tests after positive test; verify no privilege expansion.

## Exit criteria before enabling runtime
- All positive and negative tests pass with real JWTs in isolated test environment.
- A reviewed job handler is implemented and tested; no job may be claimed without it.
- OWNER approves the exact runtime enablement change.
- Login Release remains OFF unless separately approved; this worker feature flag does not release login.
- Production worker queue remains empty until acceptance is complete.
