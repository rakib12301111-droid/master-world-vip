# MASTER WORLD VIP — Supabase Token Secret Alignment Update

Date: 2026-12-03
Branch: `clean-rebuild-master-world-vip`

## Change completed
Updated `.github/workflows/supabase-target-access-diagnostic.yml` to read the new-project GitHub Actions secret `NEW_SUPABASE_ACCESS_TOKEN` instead of `SUPABASE_ACCESS_TOKEN`.

The workflow remains read-only. It calls the Supabase Management API project-list endpoint and checks for the exact new project ref `arjgfuerunsxkonfkord`. It does not modify or delete either Supabase project, change database contents, run migrations, alter Auth settings, or enable login release.

## Commit
`cb26e3e3f3e7400a689157d9953e3447f35968a5`

## Verification status
The file update was accepted by GitHub. A successful workflow run has not yet been independently confirmed in this note. The next verification is the Actions run triggered by this workflow-file push; inspect its result for:
- secret present (value must remain hidden)
- Management API HTTP 200
- exact target project visible: `arjgfuerunsxkonfkord`

If the run fails because the secret is absent, do not create another token; check the repository Actions secret name and scope. If the token lacks Management API permission, diagnose the required scope/role without touching the old project.

## Safety
Old project `lztbbrzeuyjkuiyzrsxp` was not deleted. New project `arjgfuerunsxkonfkord` was not changed beyond the read-only diagnostic workflow configuration. Production migrations and login release remain disabled.
