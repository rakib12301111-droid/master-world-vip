# Admin Auto Work lease safety — source-only proposal

## Scope and safety boundary

This is an unapplied proposal under `supabase/proposals/`, not a production migration. It must not be moved into `supabase/migrations/` or applied to either Supabase project until the exact target project, backup, restore test, and separate Owner authorization are confirmed. It does not enable the worker, login, providers, or scheduler.

## Lease model

- Claim requires a supported module, server-assigned worker ID, and bounded lease duration (30–900 seconds).
- Each claim gets a fresh opaque UUID lease token and expiry. Only service_role can call worker RPCs.
- Heartbeat and finish require the matching job, worker ID, token, running state, and an unexpired lease.
- Expired leases are recovered in bounded batches using row locks with `SKIP LOCKED`; attempts remaining means delayed requeue, otherwise terminal failure.
- Old unscoped claim and old finish signatures are revoked. Running jobs from before rollout are requeued or failed because their ownership cannot be proven.
- A unique partial index continues to enforce at most one running job per module.

## Disposable tests

The workflow `admin-auto-work-lease-safety.yml` starts an ephemeral PostgreSQL 17 service and runs synthetic fixtures only. It checks valid claim, duplicate same-module claim prevention, wrong-worker heartbeat/finish rejection, valid heartbeat/finish, retryable expiry recovery, attempt exhaustion, and stale-token rejection.

## Remaining gates

A passing disposable test is not production acceptance. Before any real worker: review this SQL; integrate provider readiness and real handler allowlisting; implement the Edge Function and a disabled scheduler; test against the correct new Supabase project only after backup/restore proof and explicit migration approval; then perform authenticated role and end-to-end acceptance. Keep Worker Runtime and Login Release OFF until all gates pass.
