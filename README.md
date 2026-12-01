# MASTER WORLD VIP — Clean Rebuild

This branch is the fresh implementation workspace. The older application implementation is not reused for the new role-auth flow.

## Current deployment and database status

- New Supabase project ref recorded in the handover: \`arjgfuerunsxkonfkord\` (\`MASTER-WORLD-VIP-NEW\`, ap-south-1).
- Production migrations \`20261130120000_secure_role_auth_foundation.sql\` and \`20261201090000_work_entitlement_foundation.sql\` were applied and the new project target was checked.
- The foundational tables are \`public.user_roles\`, \`public.profiles\`, \`public.owner_work_config\`, and \`public.work_entitlements\`; RLS is enabled and forced on these tables.
- Encrypted database export and isolated restore verification completed for the Postgres roles and public schema/data scope. This is not a full Supabase project backup and excludes Auth users, Storage objects/buckets, Realtime and project settings.
- OWNER and ADMIN role mappings were verified in provisioning workflow run [#6](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46606500095). MEMBER invitation was deferred by Auth HTTP 429; MEMBER mapping is not confirmed.
- OWNER/ADMIN invitee mailbox acceptance and password setup have not been independently verified. Do not assume login is operational.

## Authentication release gate

Three separate login entry points and dashboard scaffolds exist under \`app/owner\`, \`app/admin\`, and \`app/member\`. The public configuration intentionally keeps the anon key blank and \`authReleaseEnabled: false\`; login remains disabled. Do not enable it until all three accounts can authenticate and positive/negative role-permission tests pass.

## UI preview

The root \`index.html\` is a mobile-friendly portal preview linking to the three role login pages. The role dashboards are interface scaffolding only. Customer orders, worker execution, task assignment, wallet, payment verification, plans and earnings must not be presented as live until their backend integrations and end-to-end tests pass.

## Next delivery sequence

1. Resolve reliable Auth email delivery (custom SMTP or confirmed quota reset), then invite MEMBER without repeatedly triggering the current rate limit.
2. Have each account owner accept their own invitation and set their own password; never store user passwords in GitHub Secrets or source files.
3. Run isolated OWNER, ADMIN and MEMBER login tests, including cross-role denial tests. Keep the production login release flag disabled until 3/3 pass.
4. Implement and test the real Customer Order Portal, payment verification, 24/7 worker queue, smart assignment, member wallet and separate Admin profit ledger.
5. Update the project handover with workflow evidence and only verified completion states.

## Scale target

Large global customer/order volume is a long-term capacity goal, not current deployed capacity. It requires staged infrastructure, queue partitioning, regional deployment, cost modelling, observability and load testing.

## Cloudflare Workers API Hub (source foundation)

The \`cloudflare/\` directory contains a fail-closed API gateway foundation for the fresh rebuild. It exposes health, configuration status, Supabase Auth session validation, and a new source-level server-side role check at \`GET /api/v1/auth/role-check\`. The role check validates the Auth bearer token, then reads \`public.user_roles\` with a server-only Supabase Secret Key and accepts only one OWNER/ADMIN/MEMBER mapping. It rejects missing, unknown, or duplicate mappings.

This role-check code is source-level only: it has not been deployed to Cloudflare or verified against live Supabase credentials. The Worker still requires correct project URL, publishable key, server-side secret key, and live positive/negative tests for all three roles. Login remains disabled until the separate release gates pass.

- [Bengali Worker setup/security guide](cloudflare/README_BN.md)
- [bKash and Nagad payment integration plan](cloudflare/PAYMENTS_BN.md)

## Payment provider status

bKash Tokenized Checkout and Nagad merchant gateway are documented for secure backend integration. No merchant credentials or sandbox access have been supplied/verified; no payment endpoint, webhook settlement, wallet credit, refund or payout is live. Follow the payment plan and provider-issued current specification; do not treat browser redirects as proof of payment.

## Validation evidence

- GitHub Actions source check: [Run #11 — PASS](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46701465671). JavaScript syntax and Worker unit tests passed, including role-check success, missing mapping, invalid role, duplicate mapping and missing-secret cases.
- This CI run validates source behavior with mocked Supabase responses only; it does not prove live role authorization, live payment, or Cloudflare deployment.
