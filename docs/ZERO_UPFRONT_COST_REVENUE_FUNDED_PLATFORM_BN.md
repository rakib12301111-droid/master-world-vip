# MASTER WORLD VIP — Zero-Upfront-Cost, Revenue-Funded Platform Plan

Last updated: 10 December 2026
Status: Planning specification only. This document does not enable paid services or live financial integrations.

## 1. Owner operating instruction

Build and connect as much of the platform as safely possible without requiring the Owner to pay out of pocket in advance. Prioritize existing project resources, open-source software, disposable CI environments, official free tiers within published limits, offline-first features, and optional member-owned infrastructure.

Zero upfront cost does not mean compute, bandwidth, storage, AI inference, email/SMS, payment processing, compliance, or support are inherently free. Do not promise unlimited free hosting or internet. Do not start paid trials, attach payment methods, create billable projects, exceed free-tier quotas, or incur usage charges.

If a capability cannot operate within verified no-charge resources, keep it disabled or queued until real settled platform revenue is allocated to its cost budget and the Owner approves the provider and cap. If available budget is zero, do not provision it.

## 2. Authoritative financial policy

Use the latest Owner policy in docs/PAYOUT_METHODS_ADMIN_APPROVAL_AND_PLATFORM_COMMISSION_BN.md, Section 13:

- Qualified USD-settled automated work: 35% Admin commission of verified settled/credited USD income, recorded in USD.
- BDT-settled work: 20% Admin commission of verified settled/credited BDT income, recorded in BDT.
- USD and BDT remain separate. No implicit FX conversion or cross-currency netting.
- Commission is earned only after genuine accepted/completed work and verified settlement/reconciliation. Pending, failed, disputed, refunded or unsettled amounts do not create earned commission. Refund/chargeback reversals must be auditable.
- Earlier 20% proposal and margin-based calculation sections are superseded by Section 13.

Keep Admin commission, Owner compensation, Member payable, referral rewards, refund/chargeback reserves, taxes, provider fees, and company retained funds as separate accounting lines. The separate Admin/Owner monthly compensation policy records a ৳1,000 monthly minimum target; an unpaid internal payable is not cash and does not prove funds exist.

Important unresolved governance point: current documented commission policy does not define a separate percentage of retained company profit payable to the Owner. Do not invent an Owner profit-share percentage or treat Admin commission as Owner profit. Mark the Owner profit-share rate NOT_CONFIGURED until a separate written Owner policy defines its rate, basis, priority, timing, and tax/refund treatment.

## 3. Revenue-funded cost waterfall

For each currency independently:
1. Verify provider settlement, source reference, currency, and reconciliation.
2. Record mandatory taxes/withholding and provider/payment fees separately.
3. Protect the full Member payable and approved refund/chargeback reserves.
4. Calculate Admin commission using Section 13.
5. Record remaining company funds as retained company funds, not automatically as Owner personal profit.
6. Only after Owner approval, allocate a disclosed amount from available retained company funds to hosting, storage, bandwidth, backups, email, AI, support, and compliance.
7. Pay any separately approved Owner profit distribution only from legally distributable funds after liabilities and reserves, with approval and transfer evidence.

Never fund infrastructure, commissions, rewards, or payouts from Member deposits, unearned balances, unpaid invoices, referral liabilities, or simulated transactions. An internal ledger accrual is not withdrawable cash or proof of transfer.

## 4. Zero-upfront infrastructure strategy

### Tier A — no-charge development and validation
- Use GitHub workflows and disposable CI databases for linting, static security checks, migration-chain tests, unit tests, and synthetic payment simulations.
- Use Vercel/GitHub Pages as web/control-plane delivery only, not as persistent VPS/container compute.
- Prefer open-source components and reproducible builds.
- Use mock provider adapters with synthetic IDs and test-only balances until official sandbox access exists.
- Use offline-first PWA features and user-selected cached content where appropriate; distinguish cached content from live network services.
- Use free-tier services only after verifying current limits, terms, region support, retention, and overage behavior. Apply hard usage ceilings and alerts where supported.

### Tier B — member-owned / bring-your-own infrastructure
- Optionally allow a member or partner to connect infrastructure they own or are authorized to administer.
- Require opt-in, proof of control, least-privilege credentials, tenant isolation, resource caps, revocation, audit logs, and acceptable-use terms.
- Do not request root credentials in chat or store plaintext secrets in browser/repository.
- Label these as member/partner-provided, not platform-owned or guaranteed by MASTER WORLD VIP.
- The member/partner remains responsible for their infrastructure costs unless a separate funded agreement says otherwise.

### Tier C — revenue-funded shared hosting
- Provision shared VPS/container capacity only after a verified settled-funds reserve exists and the Owner approves provider, region, monthly cap, per-member quota, backup/egress limits, and shutdown policy.
- The 30-active-instance target is a roadmap cap across VPS and containers, not available capacity until provisioned and load-tested.
- If the reserve is exhausted, pause new provisioning. Never create automatic paid overage.

## 5. Quota and admission defaults

Until a real no-charge resource is verified:

| Resource | Default |
|---|---|
| Platform-managed VPS/container instances | 0 provisionable |
| Member-owned connected instances | 0 until ownership/security checks pass |
| Shared CPU/RAM/storage/bandwidth quota | 0 until measured and allocated |
| Paid AI/image/API calls | Disabled or mock-only |
| Live payment/payout | Disabled until official provider and finance gates pass |
| Referral reward issuance | Paused unless reward fund is actually pre-funded |
| Offline PWA/cache | Allowed within browser/device limits; no unlimited-storage promise |

For verified free-tier resources, set quotas below provider hard limits, enforce per-user rate limits, global ceilings, expiry/cleanup, abuse detection, and a kill switch.

## 6. No-upfront-cost integration order

1. Audit workflows on current main SHA; distinguish successful Pages deployment from backend readiness.
2. Run static checks, disposable PostgreSQL migration-chain tests, RLS/RBAC negative tests, finance ledger tests, and synthetic backup/restore tests without touching production.
3. Build provider-neutral interfaces and disabled-by-default feature flags; do not create provider resources.
4. Test OWNER/ADMIN/MEMBER separation, immutable tenant ownership, no cross-tenant access, and fail-closed quotas using mocks.
5. Prototype BYO infrastructure without collecting credentials until secure secret storage and revocation exist.
6. Integrate only official free endpoints with documented quotas; use mocks if credentials/registration are unavailable.
7. Build an Owner-only revenue/cost dashboard that separates settled income, Admin commission, Owner compensation payable, Member liabilities, reserves, retained funds, and operating-cost allocations. Unverified/uncollected income defaults to zero.
8. Start a provider-funded pilot only after settled reserve and explicit provider/cost cap approval; begin with one isolated test workload and verify security, load, and recovery before scaling.
9. Production activation requires backup/restore, migration preview, security review, acceptance evidence, provider/legal approval, and existing exact migration authorization. This document does not grant that authorization.

## 7. Non-negotiable release and security gates

- Do not apply Supabase migrations, change production roles/RLS, enable Login Release, activate Wallet/Payment/Referral Reward, or change production secrets as part of this document.
- Keep the legacy Production project untouched unless separately required.
- No passwords, OTPs, API keys, service-role keys, database URLs, private SSH keys, or payment PINs in source, chat, logs, or client code.
- OWNER governs; ADMIN receives only explicitly granted scopes; MEMBER controls only their own data/resources.
- Financial movements must be idempotent, audited, currency-separated, settlement-backed, and reconciled.
- A green CI check proves only the checks actually executed. It does not prove provider access, production migration, payment rails, or hosting capacity.
- Mark a feature Live only after target deployment and real acceptance tests pass.

## 8. Known blockers to resolve without cost first

- Supabase connector visibility for the intended new project remains unresolved; do not use the legacy Production project as a workaround.
- Railway authentication was connected, but the connected workspace had no projects at the last verified check; do not create a billable project.
- Referral Reward security validation and Staging secret preflight were previously reported failed; rerun current-head CI and inspect exact failures.
- Do not assume official payment, AI, email, satellite/connectivity, or shared-hosting credentials/contracts exist.
- Do not assume revenue until settlement evidence is reconciled.

## 9. Completion definition

A task is complete only when code/configuration is committed, relevant automated tests pass on the exact commit, target environment is verified, security/tenant tests pass, and external provider behavior is confirmed. Documentation, mocks, UI, and a green Pages deployment alone do not prove live integration.

Outcome: maximize usable platform capability without Owner out-of-pocket advance, keep paid capabilities disabled until funded by real settled approved platform funds, and preserve transparent Owner/Admin/Member financial rights.
