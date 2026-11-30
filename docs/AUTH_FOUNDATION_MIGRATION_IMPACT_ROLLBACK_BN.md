# MASTER WORLD VIP — Auth Foundation Migration Impact & Rollback Note

**Target:** `MASTER-WORLD-VIP-NEW` (`arjgfuerunsxkonfkord`) only  
**Migration:** `20261130120000_secure_role_auth_foundation.sql`  
**Status:** PREPARED FOR REVIEW — NOT APPLIED TO PRODUCTION  
**Approval gate:** `APPLY-MASTER-WORLD-VIP-MIGRATIONS`

## Expected changes

1. Create `public.user_roles` if absent:
   - `user_id` primary key and FK to `auth.users(id)`, cascading on Auth-user deletion.
   - `role` restricted to `OWNER`, `ADMIN`, `MEMBER`.
   - timestamps `created_at`, `updated_at`.
   - RLS enabled and forced; revoke privileges from `public`, `anon`, `authenticated`; grant all to `service_role`.
2. Create `public.profiles` if absent:
   - `user_id` primary key and FK to `auth.users(id)`, cascading on Auth-user deletion.
   - `display_name` and timestamps.
   - RLS enabled and forced; revoke `public` and `anon`; grant authenticated select/update.
   - authenticated SELECT/UPDATE policies limit rows and updated row ownership to `auth.uid()`.
3. Replace the two named profile policies if they already exist.

## Data and compatibility impact

- This migration does not create Auth users or assign role rows.
- It does not deploy an Edge Function or enable browser login.
- The role map is intentionally inaccessible to browser roles; the trusted role-gate function reads it using the server-side service-role key only after validating the caller JWT.
- If either table already exists with a different schema, `CREATE TABLE IF NOT EXISTS` will not reconcile its columns/constraints. Inspect before apply.
- Existing objects with the same policy names on `public.profiles` will be dropped and recreated.
- Auth-user deletion cascades to corresponding role/profile rows.
- The disposable PostgreSQL 17 test passed with a minimal Auth compatibility shim. This is not a full Supabase Auth or hosted-project test.

## Pre-apply checklist

- [ ] Confirm exact project ref is `arjgfuerunsxkonfkord`.
- [ ] Confirm latest recoverable encrypted backup is still available and validate its expiry before any production write.
- [ ] Resolve the `supabase_migrations.schema_migrations` absence using documented CLI/project inspection; do not manually edit migration history.
- [ ] Read live table/column/policy/grant state and compare it with this migration.
- [ ] Confirm no pre-existing app data would be overwritten or stranded.
- [ ] Obtain the exact separate approval phrase: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.

## Rollback outline (manual, guarded)

Rollback is not an automatic workflow and must not be run blindly. First stop login/role-gate traffic and take/verify a fresh backup. Confirm no real user/profile/role data needs retention and inspect dependencies.

Only if the two tables were created solely by this migration and contain no required data, an operator may remove the policies and tables in this order:

```sql
drop policy if exists "profile owner can update own profile" on public.profiles;
drop policy if exists "profile owner can read own profile" on public.profiles;
drop table if exists public.profiles;
drop table if exists public.user_roles;
```

Do not use `CASCADE`. If dependencies prevent removal, stop and review them rather than forcing deletion. If the tables pre-existed or contain user data, do not drop them; prepare a targeted corrective migration instead. Restore from the verified backup only after an explicit recovery decision.

## Current gate

Production apply, Auth-user provisioning, Edge Function deployment, live role/login tests, and login enablement remain blocked until the pre-apply checklist is complete and the exact approval phrase is separately provided.
