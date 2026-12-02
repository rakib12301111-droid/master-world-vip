# OWNER / ADMIN / MEMBER acceptance tests

Status: NOT RUN — requires working Supabase project access and Auth integration.

- [ ] Three distinct Auth UUIDs exist and match the approved account-to-role mapping.
- [ ] OWNER can sign in and read Owner-only resources.
- [ ] ADMIN can sign in and perform allowed admin actions.
- [ ] ADMIN is denied every Owner-only operation (negative test).
- [ ] MEMBER can sign in and access only member resources.
- [ ] MEMBER is denied ADMIN and OWNER operations (negative tests).
- [ ] No client can read or update role mappings.
- [ ] No self-role escalation, impersonation, or cross-account profile access.
- [ ] Password recovery email is delivered; valid one-time recovery token resets password.
- [ ] Expired/reused/invalid recovery tokens are rejected.
- [ ] Sign-out invalidates the active app session as expected.

Record Auth UUIDs only where appropriate; never record passwords, OTPs, recovery tokens, or secrets. Mark PASS only with actual run evidence and database read-back.


## Dashboard routing source status — 1 December 2026

- [x] Successful role-gate response now routes the session to the matching role dashboard.
- [x] Each dashboard rechecks the active Supabase session and calls the server-side `role-gate` before showing protected workspace content.
- [x] Role mismatch or missing session signs out/returns to that role's login page.
- [x] Login pages no longer prefill personal email addresses.
- [x] OWNER, ADMIN and MEMBER dashboard UI scaffolds added.
- [ ] Supabase Auth live test, deployed Edge Function test and all role acceptance cases remain NOT RUN.
- [ ] Dashboard panels are UI scaffolds; business data and actions are not connected.
- [ ] Login remains disabled until configuration and live security tests pass.


## Runtime verification update — 2 December 2026

Status: PARTIAL — LOGIN MUST REMAIN DISABLED.

Evidence:
- Role Gate Edge Function deployment and read-only deployment listing: PASS, workflow run [46883745098](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46883745098), commit `f82d801bfd3bad251e875e974fd732b24252499e`.
- Live database account/role read-back: OWNER=OK, ADMIN=OK, MEMBER=OK; authenticated role-table privileges denied and service-role privileges verified (PERMISSION_CHECK=PASS), workflow run [46874617026](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46874617026).
- Earlier read-only Auth audit: OWNER email confirmed, password credential exists, successful sign-in recorded; ADMIN and MEMBER emails unconfirmed, password credentials not set, and no successful sign-in recorded, workflow run [46706247413](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413).

Still NOT RUN / NOT VERIFIED:
- Actual password sign-in for all three roles against the currently deployed Role Gate.
- Positive authorization tests for each role and negative cross-role tests (OWNER-only denied to ADMIN/MEMBER; ADMIN-only denied to MEMBER; member-to-member private data isolation).
- Forged role, self-role escalation, impersonation, protected RPC/API and RLS enforcement tests.
- Password recovery and sign-out/revocation acceptance tests.

Important distinction: a database password hash/credential and a prior sign-in timestamp are not proof that the current app login flow and deployed Role Gate work end-to-end. OWNER/ADMIN/MEMBER role-row checks are not authorization-boundary runtime tests. Do not mark these acceptance cases PASS without live request/response evidence.

Next safe prerequisite: ADMIN and MEMBER must each confirm their own invitation/email and set their own password using the Supabase Auth flow. Do not request or store passwords, OTPs, recovery links, access tokens, or service keys in chat or repository files. Then run a dedicated non-production/read-only runtime acceptance workflow using protected GitHub Actions secrets and report redacted status only.

Release rule: keep app login release flag disabled until every required positive and negative runtime test passes. No production migration, role reassignment, wallet mutation, or referral payout is authorized by this update.


## User prerequisite and release gate — 2 December 2026, 18:45 Bangladesh time

- [ ] ADMIN account owner independently confirms their own Supabase Auth invitation/email and sets a password.
- [ ] MEMBER account owner independently confirms their own Supabase Auth invitation/email and sets a password.
- Never send passwords, OTPs, recovery links, access tokens, or service keys to ChatGPT or commit them to the repository.
- After both prerequisites, run the protected, redacted runtime acceptance workflow for OWNER, ADMIN, and MEMBER: actual password sign-in, expected-role positive access, cross-role negative access, forged-role/self-escalation/impersonation denial, protected RPC/API and RLS isolation, recovery-token behavior, and sign-out/session revocation.
- Current result remains PARTIAL / NOT RUN for runtime acceptance. Role Gate deployment and database role mapping/permission checks retain their separately evidenced PASS status; they do not prove end-to-end login.
- Release decision: LOGIN CLOSED until every required runtime case passes with redacted evidence. No production migration, role reassignment, wallet mutation, or referral payout is authorized.
