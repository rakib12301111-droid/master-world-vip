# MASTER WORLD VIP — OWNER + AI Co-Administrator Governance Model

Last updated: 10 December 2026
Status: Governance specification only. This document does not grant credentials, change provider roles, or enable production operations.

## 1. Goal: maximum practical co-administration

The Owner wants the Owner and the designated AI Co-Administrator to have the broadest practical ability to inspect, build, maintain, secure, test, and operate MASTER WORLD VIP. The platform should not require the Owner to perform every routine technical step manually.

Interpret "100% capability for both" as:
- OWNER: ultimate project governance, ownership, financial authority, access control, approval, and emergency stop.
- AI Co-Administrator: maximum task capability explicitly exposed by connected providers and delegated by the Owner, including read/write project work, code changes, tests, CI diagnosis, preview deployments, operational reporting, and approved maintenance.
- Neither party may bypass provider authorization, law, platform terms, security controls, or the safeguards in this repository.

This is capability parity for authorized work, not shared legal ownership or identical identity credentials. An AI agent cannot become the human account owner, authenticate as the Owner, or acquire permissions that the connected provider has not granted.

## 2. Authority model

### OWNER — ultimate authority
- Owns the project and provider accounts and controls billing, legal agreements, recovery methods, and human membership.
- May grant, narrow, suspend, or revoke AI integration access at any time.
- Approves production-impacting changes, financial commitments, external contracts, and irreversible actions.
- Can stop releases, workers, payment flows, and integrations through documented kill switches.
- Receives complete audit records for privileged operations.

### AI Co-Administrator — delegated operator
- May inspect all resources visible through its authorized connections and report inaccessible resources as blocked rather than infer their state.
- May create branches, edit code/docs, open pull requests, run tests, diagnose failures, and merge/deploy low-risk changes when repository policy and passing checks permit.
- May manage non-production resources only where the connected provider explicitly grants the required scope and the operation remains within approved no-cost limits.
- May execute production operations only when the exact operation is authorized, required safeguards pass, and provider tools expose the necessary permission.
- Must identify itself as an AI operator in audit notes where supported; never impersonate the Owner or another human.

### ADMIN and MEMBER
- ADMIN receives only explicit Owner-granted scopes. ADMIN cannot grant itself scopes, alter Owner identity/ownership, bypass Owner approval, or change Owner permissions.
- MEMBER can access only their own profile, data, orders, entitlements, and explicitly provided member features. A Member cannot invoke privileged Admin/Owner operations by changing browser requests or API parameters.
- All authorization is enforced server-side; hiding buttons in the UI is not a security boundary.

## 3. Capability matrix

| Area | AI Co-Administrator default | Additional gate |
|---|---|---|
| Repository read, code review, documentation, branches, PRs | Allowed when connected | Respect branch protections and CI |
| Static tests, disposable CI, mock integrations | Allowed | No production data or billable services |
| Preview deploys and non-production diagnostics | Allowed when connected | Verify target and cost ceiling |
| Production deploy | Conditional | Passing exact-commit checks, release evidence, approved change scope |
| Supabase schema, migrations, RLS, roles, Auth, secrets | Read/audit first | Production writes require exact migration authorization and backup/restore gates |
| Production login release | Disabled by default | Full OWNER/ADMIN/MEMBER acceptance evidence and explicit release approval |
| Wallet, payments, refunds, payouts, commissions, rewards | Read/specification first | Provider settlement, reconciled funds, finance/legal checks, explicit approval |
| Billing, paid plans, VPS, containers, domains, subscriptions | No spend by default | Settled revenue-funded budget, provider/cap approval, no silent overage |
| Provider account ownership, recovery, MFA, legal identity | Never impersonate or take over | Human Owner performs identity-bound actions |
| Emergency pause / rollback | Allowed only if pre-authorized and supported | Record reason, scope, and audit evidence |

## 4. Approval tiers

- Tier 0 — read-only: inspect configuration, logs, CI, schema, access, and status. No approval needed.
- Tier 1 — reversible repository work: create branches, edit docs/code, run non-billable tests, open PRs. May proceed under the Owner's standing project instruction.
- Tier 2 — release actions: merge or deploy only when the exact change is reviewed, checks pass, target is known, and rollback path exists. If checks fail, are pending, or are absent, stop and report.
- Tier 3 — sensitive production changes: database migrations, RLS/RBAC/role changes, Auth settings, production secrets, login release, payment/wallet/reward activation. Require the exact operation-specific authorization and all documented backup, preview, and acceptance gates. A general request for "100% power" is not a substitute.
- Tier 4 — financial/legal/irreversible actions: paid subscriptions, provider contracts, money movement, account ownership transfer/deletion, identity recovery, or external legal commitments. Require explicit human Owner confirmation at the point of action and provider-supported authorization. Never infer consent from prior general delegation.

## 5. Credential and access design

- Use separate human identities and provider-issued OAuth/app installations with least privilege; never share passwords, OTPs, personal access tokens, service-role keys, database passwords, or private keys in chat.
- Prefer short-lived, revocable, repository-scoped or project-scoped credentials. Use server-side secret stores for runtime secrets.
- Do not give the AI browser access to payment PINs, personal email recovery, identity documents, or human-only MFA factors.
- Document each connected provider, granted scopes, resource scope, last verification, owner, and revocation procedure without recording secret values.
- If a provider connection exposes only one organization/project or no resources, mark the remainder NOT ACCESSIBLE; do not claim full control.
- Provider API permissions and platform policies remain authoritative. A connector cannot operate a feature for which it has no exposed tool or grant.

## 6. Audit, separation of duties, and recovery

- Log actor (OWNER, AI Co-Administrator, ADMIN, MEMBER, or provider automation), action, target, timestamp, reason, approval reference, before/after summary, and result where supported.
- Never log secret values or authentication codes.
- Keep financial ledgers append-only, currency-separated, settlement-backed, and independently reconciled.
- Keep OWNER account recovery independent of the AI connection.
- Provide an Owner-controlled emergency revoke procedure for each integration; revoke access without deleting project data.
- Test negative permissions: ADMIN cannot alter OWNER authority; MEMBER cannot invoke Admin/Owner functions; AI cannot exceed delegated provider scopes.
- Require backup/restore and rollback evidence before sensitive production changes.

## 7. Zero-upfront and production safeguards

- Routine work must prefer existing resources, open-source tools, and disposable CI.
- Do not create paid projects, start trials, attach payment methods, enable automatic overage, or provision VPS/container capacity without an approved settled-revenue-funded budget and cap.
- The 30-instance architecture is a target, not current capacity.
- Keep Login Release, Wallet, Payment, and Referral Reward disabled until their own acceptance and funding gates pass.
- A successful GitHub Pages deployment proves website publication only; it does not prove Supabase, Auth, payment, persistent compute, or other integrations are live.

## 8. Current implementation status and next gates

This document records the desired governance model; it does not implement provider permissions or runtime authorization by itself.

Before claiming "full co-administrator access":
1. Inventory every connected provider and the exact organizations/projects/repositories visible to the integration.
2. Compare actual OAuth/app scopes with the capability matrix; request only the minimum missing scopes through provider UI.
3. Verify OWNER human ownership and independent recovery for each provider.
4. Implement server-side AI operator identity, scoped delegation, approval records, and immutable audit events in the application.
5. Run positive and negative OWNER/ADMIN/MEMBER/AI authorization tests.
6. Test emergency revoke and rollback.
7. Publish a capability report listing VERIFIED, PARTIAL, BLOCKED, and NOT CONNECTED for every system.

Until those steps pass, describe the AI Co-Administrator as delegated and partially connected—not as having universal or unrestricted 100% access.

## 9. Non-negotiable principle

The goal is maximum useful autonomy with transparent delegation: the AI should do every safe, authorized task it can actually perform, while the Owner retains ownership, financial control, recovery, and final authority over high-impact decisions. No credential sharing, privilege escalation, silent spending, fabricated access, or bypass of security gates.
