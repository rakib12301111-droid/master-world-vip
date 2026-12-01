# MASTER WORLD VIP — Clean Rebuild

This branch is the fresh implementation workspace. The older application implementation is not reused for the new role-auth flow.

## Current deployment and database status

- New Supabase project: `arjgfuerunsxkonfkord` (ap-south-1).
- Production migrations `20261130120000_secure_role_auth_foundation.sql` and `20261201090000_work_entitlement_foundation.sql` were applied and the new project target was checked.
- The foundational tables are `public.user_roles`, `public.profiles`, `public.owner_work_config`, and `public.work_entitlements`; RLS is enabled and forced on these tables.
- Encrypted database export and isolated restore verification completed for the Postgres roles and public schema/data scope. This is not a full Supabase project backup and excludes Auth users, Storage objects/buckets, Realtime and project settings.
- OWNER and ADMIN role mappings were verified in provisioning workflow run [#6](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46606500095). MEMBER invitation was deferred by Auth HTTP 429; MEMBER mapping is not confirmed.
- OWNER/ADMIN invitee mailbox acceptance and password setup have not been independently verified. Do not assume login is operational.

## Authentication release gate

Three separate login entry points and dashboard scaffolds exist under `app/owner`, `app/admin`, and `app/member`. The public configuration intentionally keeps the anon key blank and `authReleaseEnabled: false`; login remains disabled. Do not enable it until all three accounts can authenticate and positive/negative role-permission tests pass.

## UI preview

The root `index.html` is a mobile-friendly portal preview linking to the three role login pages. The role dashboards are interface scaffolding only. Customer orders, worker execution, task assignment, wallet, payment verification, plans and earnings must not be presented as live until their backend integrations and end-to-end tests pass.

## Next delivery sequence

1. Resolve reliable Auth email delivery (custom SMTP or confirmed quota reset), then invite MEMBER without repeatedly triggering the current rate limit.
2. Have each account owner accept their own invitation and set their own password; never store user passwords in GitHub Secrets or source files.
3. Run isolated OWNER, ADMIN and MEMBER login tests, including cross-role denial tests. Keep the production login release flag disabled until 3/3 pass.
4. Implement and test the real Customer Order Portal, payment verification, 24/7 worker queue, smart assignment, member wallet and separate Admin profit ledger.
5. Update the project handover with workflow evidence and only verified completion states.

## Scale target

Large global customer/order volume is a long-term capacity goal, not current deployed capacity. It requires staged infrastructure, queue partitioning, regional deployment, cost modelling, observability and load testing.

## Cloudflare Workers API Hub (source foundation)

The `cloudflare/` directory contains a fail-closed API gateway foundation for the fresh rebuild. It currently exposes health, configuration status, and a Supabase Auth session check only. It is not deployed. OWNER/ADMIN/MEMBER authorization and business APIs are not implemented here yet. See [Bengali setup and security notes](cloudflare/README_BN.md). Validate locally with `node --test tests/cloudflare-worker.test.mjs`.
