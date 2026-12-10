# MASTER WORLD VIP — Hybrid Server Platform

## Product decision

MASTER WORLD VIP will support both:
1. **VPS instances** — isolated virtual machines with their own OS/runtime and resource allocation.
2. **Application containers** — isolated app/service workloads managed by a container orchestration layer.

The initial product capacity target is **30 concurrently active server instances total across both types**, not 30 VPS plus another 30 containers. The allocation can be mixed (for example, 10 VPS + 20 containers). This is a software capacity target only; it is not a claim that compute capacity has been provisioned or that 30 instances can currently run.

## Account and tenant model

- Every server belongs to exactly one tenant/account and has an immutable owner user ID.
- Members can create and manage only their own servers within their assigned plan, quota and permission scope.
- OWNER has platform governance and emergency suspension authority.
- ADMIN receives only explicit OWNER-granted scopes; ADMIN cannot alter OWNER identity, platform ownership, billing custody or protected governance settings.
- Cross-tenant listing, logs, console, snapshots, environment variables and storage are denied by default.
- Support staff access is time-bound, audited, reason-coded and only available when authorized.
- A member's server remains that member's resource; platform staff do not silently transfer ownership.

## Core application modules

- Server Center: inventory, create request, detail view, lifecycle status and usage.
- VPS Manager: provider-backed VM provisioning, start/stop/reboot, image/region/size selection, console access and snapshot workflows.
- Container Manager: image/build configuration, isolated runtime, health checks, logs, deploy/redeploy and rollback.
- Resource & Quota Center: CPU, memory, storage, bandwidth, instance count and spend limits.
- Monitoring Center: health, availability, resource metrics, deployment events and provider incidents.
- Backup & Recovery: encrypted snapshots/backups, retention policy, restore test tracking and owner-controlled restore.
- Notification Center: in-app alerts first, with optional email/push delivery after consent and provider setup.
- Provider Connections: approved infrastructure providers and customer-owned VPS connections, with least-privilege credentials stored server-side only.

## Control-plane architecture

The MASTER WORLD VIP app is the control plane, not the compute host itself.

- A server-side API authenticates every request and checks tenant ownership, role scopes, plan entitlement, quotas and spending limits.
- A provider adapter interface separates the app from individual VPS and container providers.
- A durable job queue handles provisioning, deletion, backups, deploys and other long-running operations with retries and idempotency.
- A reconciler compares desired state with provider-reported actual state and records drift/errors.
- Postgres stores tenant metadata, ownership, desired state, audit events and provider references. It must not store plaintext provider secrets.
- Secrets are stored in a managed server-side secret store and never returned to browser clients.
- Container workloads require a hardened runtime, image policy, network isolation, per-tenant resource limits, non-root execution where supported, patched hosts and audit logging.
- VPS workloads require provider-level isolation, secure SSH/key handling, firewall defaults and explicit recovery controls.
- The app must not expose a raw host/root shell to ordinary members.

## Capacity and admission control

- Hard product cap: 30 active instances total across VPS and containers until a capacity review approves a higher limit.
- Provisioning is rejected or queued when the global cap, tenant quota, provider quota or resource budget would be exceeded.
- Capacity must be backed by measured provider CPU/RAM/storage/network availability and load tests; the number 30 must never be displayed as available capacity until provisioned and tested.
- Per-tenant quotas and platform-wide budget ceilings prevent one member from exhausting shared capacity.
- Emergency stop/suspend is audited and must not erase member data.
- A server marked active must be confirmed by provider health/status, not just a successful UI click.

## Security and privacy requirements

- Enforce server-side RBAC and tenant-scoped database policies on every read and write.
- Never trust client-supplied tenant IDs, owner IDs, role names or resource quantities.
- Use short-lived scoped credentials where providers support them; rotate and revoke credentials.
- Encrypt sensitive configuration at rest and in transit.
- Keep audit trails for create, start, stop, restart, deploy, snapshot, restore, permission changes, support access and billing actions.
- Rate-limit provisioning and destructive operations; require confirmation and recent re-authentication for delete/restore/ownership changes.
- Do not permit members to scan, access or administer another member's server.
- Use abuse controls for malware, phishing, spam, cryptomining, denial-of-service and unlawful content; publish acceptable-use rules and an incident response process.
- Backups require retention limits, access controls and periodic restore tests.

## Notifications

Notify the server owner and authorized platform operators about:
- provisioning success/failure and quota rejection;
- server offline/unhealthy state;
- CPU, memory, storage or bandwidth threshold breaches;
- backup failure and restore completion;
- suspicious access, permission changes and provider credential errors;
- scheduled maintenance and provider incidents.

Notification channels are separately configured. In-app notifications are the baseline; browser push/email require their own provider configuration, user consent and live delivery tests. Never include passwords, private keys or secret environment values in notifications.

## Rollout gates

1. Keep the module feature-flagged and unavailable to ordinary members until backend authorization is verified.
2. Build schema/API/provider adapter and test in a disposable environment.
3. Complete threat model, tenant-isolation tests, quota tests, abuse controls and audit review.
4. Connect a provider only after the OWNER selects a provider and approves its billing/cost limits.
5. Verify one test container and one test VPS end-to-end before increasing concurrency.
6. Load-test a mixed fleet up to the approved capacity; verify actual compute, storage, network and recovery behavior.
7. Enable member self-service gradually, with per-plan quotas and a clear acceptable-use policy.
8. Do not claim production readiness or 30-server availability until all gates pass.

## Current implementation status

This document records the approved product direction. It does **not** provision infrastructure, connect a hosting provider, create live VMs/containers, alter Supabase, configure billing, or enable member self-service. Those actions require provider selection, budget limits, backend authorization, secure credentials and verified tests.

## Owner decisions required before live provisioning

- VPS and container infrastructure providers and regions.
- Monthly platform budget and per-member spending/quota limits.
- Whether members may connect their own VPS (BYO infrastructure) in addition to platform-managed capacity.
- Supported operating systems, container image policy and acceptable-use rules.
- Backup retention and recovery objectives.

## Environment discovery snapshot — 10 December 2026

Read-only checks performed while preparing this plan:

- Railway authentication is connected for the project operator account, but the connected personal workspace currently has **zero Railway projects**. No compute project, VM, container, volume or deployment was created during this check.
- The target Supabase project remains the intended backend, but connector access is still blocked. Supabase Support ticket **SU-590072** has only been acknowledged automatically; a human confirmation of organization/project access has not been received. The account verification email must be completed by the mailbox owner.
- A recent Staging migration workflow did not reach migration preview/apply because its Staging-secret preflight failed. The separate encrypted Staging backup and isolated restore-proof job succeeded.
- A separate migration-safety workflow failed its referral-reward security validation. That blocker must be resolved before treating the migration checks as green.
- This PR's architecture-only commit has no associated pull-request workflow run yet. It is not a production implementation or deployment.

These observations are status evidence, not authorization to create billable resources or change any Supabase project. Do not point staging workflows at the legacy production project. Do not apply migrations or enable Login/Wallet/Payment release flags as part of server-platform work.
