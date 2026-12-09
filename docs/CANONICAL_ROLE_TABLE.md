# Canonical Role Table — clean rebuild

## Decision

The clean-rebuild project uses `public.user_roles` as its single application role source. Do not create or restore `public.app_user_roles` in the new Supabase project.

## Repository audit

The `clean-rebuild-master-world-vip` branch was inspected across all 19 TypeScript/SQL files under:

- `supabase/functions/`
- `supabase/migrations/`
- `supabase/tests/`

No `app_user_roles` references were found in those active clean-rebuild source paths. The role-gate reads `user_roles` and retains the separate `admin_permission_scopes` check for ADMIN permissions.

The older repository `main` branch contains legacy files that still reference `app_user_roles`. Those files are not part of the clean-rebuild branch's active Supabase function/migration/test set. Do not run those legacy migrations or deploy those legacy functions against the new project. Port functionality only after a separate review against the OWNER/ADMIN/MEMBER model.

## Safety boundary

This change adds a static CI guard and documentation only. It does not create, rename, or alter database tables, policies, roles, users, secrets, or deployed functions. Login Release remains OFF until runtime authorization tests pass.
