# Worker Recovery API — Staging deploy and scheduled recovery

Date: 1 December 2026
Target project ref: `awatzrapqrteybgspqlq` (Staging target identified from prior Dashboard evidence)

## What changed in source

- `worker-recover-expired` now supports two separately authenticated paths:
  - OWNER/ADMIN session using Supabase Auth plus the mapped `public.user_roles` row.
  - GitHub Actions scheduler using a dedicated secret header checked in constant time.
- `supabase/config.toml` sets `verify_jwt = false` only for this endpoint because it performs its own explicit authentication. All other function JWT settings remain unchanged.
- Added a manual, exact-target Staging deployment workflow. It deploys only `worker-recover-expired`; it does not run SQL migrations.
- Added a five-minute GitHub Actions recovery schedule with non-overlapping concurrency and fail-closed secret/project checks.

## Required one-time owner configuration

Add these GitHub Actions repository/environment secrets (never put values in source or chat):

1. `SUPABASE_ACCESS_TOKEN` — Supabase personal access token for CLI deployment.
2. `STAGING_PROJECT_REF` — must be exactly `awatzrapqrteybgspqlq`; the workflow rejects any other ref.
3. `STAGING_SUPABASE_URL` — must be exactly `https://awatzrapqrteybgspqlq.supabase.co`.
4. `STAGING_WORKER_RECOVERY_SCHEDULER_SECRET` — random secret with at least 32 characters.
5. `STAGING_SUPABASE_ANON_KEY` — Staging project's public anon/publishable API key, used only as the API gateway `apikey` header; never use a service-role/secret key here.

Also set `WORKER_RECOVERY_SCHEDULER_SECRET` in the target Staging project's Edge Function Secrets to the exact same random value. Do not reuse the Supabase service-role key as this scheduler secret.

## Safe activation order

1. Confirm the Staging project is the intended non-Production target and that its reviewed worker migration/RPC already exists. This workflow intentionally does not apply migrations.
2. Add the five GitHub secrets above and the matching Supabase Edge Function secret.
3. Run **Deploy Worker Recovery API to Staging** manually and enter `DEPLOY-RECOVERY-TO-STAGING`.
4. Run **MASTER WORLD VIP Staging Worker Recovery Scheduler** manually once; require HTTP 200 and JSON `success=true, trigger=scheduler`.
5. Confirm the scheduled workflow is enabled on the repository's default branch. GitHub scheduled events run from the default branch only; a feature-branch PR alone does not activate the five-minute schedule.
6. Inspect several consecutive runs and verify expired leases are retried, exhausted jobs are failed/disputed according to the database policy, and no duplicate active lease is created.

## Not claimed complete

- No deployment was performed by this source change.
- No GitHub/Supabase secrets were created or changed. Supabase connector project listing is currently returning an empty project list, so live Dashboard state could not be re-read in this session.
- No live Staging API response or recurring scheduler run has yet been observed.
- No Production migration, Production function, live payment, or payout was changed.
- The Staging database migration must already be present; if not, stop and run the separate reviewed Staging-only migration process before enabling the scheduler.
