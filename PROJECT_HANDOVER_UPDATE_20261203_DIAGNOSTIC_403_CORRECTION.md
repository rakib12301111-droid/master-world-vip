# MASTER WORLD VIP — Diagnostic Run Failure and Correction

Date: 2026-12-03
Branch: `clean-rebuild-master-world-vip`

## Failed run analyzed
Run #2: `47077050071`
Job: `144150907124`
URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/47077050071

Confirmed from logs:
- `NEW_SUPABASE_ACCESS_TOKEN` exists in GitHub Actions; value stayed masked.
- The workflow's request to `GET /v1/projects` returned HTTP 403.
- This endpoint lists projects at account/organization level. A scoped token restricted to a single project may not have the broader permission needed for this list operation. Therefore this failure does not establish that the new project itself is inaccessible.

## Correction committed
Updated `.github/workflows/supabase-target-access-diagnostic.yml` to use the project-specific read endpoint:
`GET https://api.supabase.com/v1/projects/arjgfuerunsxkonfkord`

This aligns with Supabase's scoped PAT documentation: Project Settings — Read permits GET /v1/projects/{ref}. The diagnostic remains read-only and checks the exact new project ref.

Correction commit: `14ce99e3674e26bd8a6b55b158b129b13d23d4ae`

## Current verification state
The updated workflow file is confirmed on branch `clean-rebuild-master-world-vip`. No workflow run was returned for the correction commit at the time this record was written, so the corrected endpoint has not yet been tested in GitHub Actions. Do not call the correction successful until a run returns HTTP 200 and prints `TARGET_VISIBLE`.

## Safety
No new token was created. No secret value was read or exposed. Neither Supabase project was deleted or modified. No database writes, migrations, Auth configuration changes, or login release occurred.
