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
