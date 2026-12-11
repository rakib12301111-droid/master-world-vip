# MASTER WORLD VIP — Zero-cost-first Admin Auto Work plan

**Decision:** until the Owner explicitly changes this policy, all five modules must operate at a hard BDT 0 provider/hosting budget. No paid plan, paid API, trial that later bills, card-required free credit, overage billing, or automatic upgrade is permitted. Never ask for credentials in chat.

## What “free” means here

A free tier is acceptable only when the provider's current terms allow the intended use, do not require a payment method or paid upgrade, and have a documented hard quota/limit that prevents charges. “Free trial”, “free credits”, “free to sign up”, or “open source” does not prove a hosted production service costs zero. Self-hosting still requires compute, bandwidth, storage and maintenance. A free tier can pause, rate-limit, change, or disappear; no uptime or volume guarantee is implied.

## Five-module implementation path

| Module | Zero-cost-first candidate | Production boundary |
|---|---|---|
| AI Data Processing | deterministic, local rules for validation, parsing, deduplication and summaries; no LLM API required | Do not label deterministic processing as AI. Real AI stays disabled until a provider with confirmed no-cost commercial terms is approved. |
| AI Translation & Documents | open-source Argos/LibreTranslate can be run locally/offline | Hosted public endpoints are not a dependable free production provider. Self-hosting needs a machine; do not deploy until a genuinely free host and license/data review are confirmed. |
| PDF Automation | client-side PDF processing with a pinned open-source library where feasible | Server-side PDF jobs need a supported runtime/library and resource tests. No paid conversion API. |
| Image Processing | browser Canvas/Web APIs for basic resize/crop/format operations | Supabase Edge Functions do not support native multithreaded libraries such as sharp/libvips; do not assume server image transforms will work there. Keep advanced/server image jobs disabled until tested. |
| Website Monitoring & Reporting | low-frequency HTTP checks with a strict free quota; GitHub Actions or existing free platform scheduler only after quota and reliability review | No SLA, no continuous monitoring, no paid uptime provider. Existing five-minute Supabase Cron is the MEMBER worker-recovery job, not this module's scheduler. |

## Provider and secret policy

The current code uses server-only environment names:
- AI Data Processing: `AI_DATA_PROCESSING_PROVIDER_URL`, `AI_DATA_PROCESSING_API_KEY`
- AI Translation & Documents: `AI_TRANSLATION_PROVIDER_URL`, `AI_TRANSLATION_API_KEY`
- PDF Automation: `PDF_PROVIDER_URL`, `PDF_API_KEY`
- Image Processing: `IMAGE_PROVIDER_URL`, `IMAGE_API_KEY`
- Website Monitoring: `MONITORING_PROVIDER_URL`, `MONITORING_API_KEY`

The URL/key pairs are optional for offline/local handlers but mandatory for any external provider adapter. Never put secret values in GitHub, client bundles, logs, docs, screenshots, or chat. Use the hosting provider's encrypted secret manager. Provider metadata must include Owner approval, terms/contract reference, quota, expiry/review date and a hard zero-spend setting where supported. Missing/expired/ambiguous terms mean disabled.

## Worker, scheduler and migration order

1. Implement and test a genuine handler for each supported capability. No dummy/no-op handlers; no module may be described as AI unless it actually uses a permitted AI model.
2. Separate local/offline handlers from external provider adapters. A module with no external provider must not require a fake API key, but it must still pass its own capability and security tests.
3. Keep the worker kill switch OFF while developing. Edge Function must authenticate scheduler calls, validate Owner-approved module/provider configuration, claim only the matching work type, maintain lease heartbeat, enforce time/size/attempt/budget limits, redact secrets, and use idempotency.
4. Scheduler must have a strict daily invocation ceiling and stop-on-quota behavior. Do not reuse or rename the existing MEMBER worker-recovery cron.
5. Before hosted migration: encrypted backup, decrypt/restore into disposable PostgreSQL, compare schema/data checksums, review ordered migration and RLS/RBAC, fix the historical role-table/case mismatch, then request the exact Owner approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`. No hosted database writes before that phrase.
6. Production acceptance must include authenticated OWNER/ADMIN/MEMBER positive and negative tests, provider terms/quota proof, job claim/heartbeat/finish/retry/recovery, scheduler disable/enable, secret-redaction, budget cap, and a full end-to-end run. Keep Worker Runtime and Login Release OFF until all pass.

## Current state

This document is a plan, not a claim that any module is live. The current tested dispatch/lease code and SQL proposals are not production handlers, provider connections, a deployed Edge Function, scheduler integration, or Production Acceptance. No hosted Supabase migration has been applied by this plan.

## References

- Supabase Free Plan and quotas: https://supabase.com/pricing
- Supabase Edge Function limits: https://supabase.com/docs/guides/functions/limits
- Cloudflare Workers Free limits and paid-plan distinction: https://developers.cloudflare.com/workers/platform/limits/ and https://developers.cloudflare.com/workers/platform/pricing/
- LibreTranslate is open source and self-hostable; its managed production API requires a paid key: https://docs.libretranslate.com/guides/faq/ and https://docs.libretranslate.com/
