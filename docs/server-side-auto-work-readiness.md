# Server-side Auto Work: fail-closed provider readiness

## Status

This change adds a side-effect-free readiness gate and a local CI contract test. It is **not** a deployed worker, a job handler, a provider integration, or Production acceptance.

## Required sequence

1. A trusted server-side scheduler loads the module's control-plane state.
2. It confirms the global worker switch and that specific module are enabled.
3. It calls `evaluateProviderReadiness` with the work type and server-only environment configuration.
4. If the result is not ready, it records a sanitized blocked status and **must not call any claim RPC or claim Edge Function**.
5. Only after provider readiness, ownership/scope checks, concurrency limits, and an explicit reviewed handler are satisfied may a future worker claim a job.
6. The handler must heartbeat within its lease, enforce timeout/size limits, and submit or fail through authenticated server-side RPCs. Expired leases remain recoverable.

## Provider contract

Each of the five modules requires a non-empty provider URL and API key:

| Module | URL variable | Credential variable |
|---|---|---|
| `ai_data_processing` | `AI_DATA_PROCESSING_PROVIDER_URL` | `AI_DATA_PROCESSING_API_KEY` |
| `ai_translation_documents` | `AI_TRANSLATION_PROVIDER_URL` | `AI_TRANSLATION_API_KEY` |
| `pdf_automation` | `PDF_PROVIDER_URL` | `PDF_PROVIDER_API_KEY` |
| `image_processing` | `IMAGE_PROVIDER_URL` | `IMAGE_PROVIDER_API_KEY` |
| `website_monitoring_reporting` | `MONITORING_PROVIDER_URL` | `MONITORING_PROVIDER_API_KEY` |

No provider values are configured or stored by this change. The readiness helper returns missing variable names only, never values.

## Safety invariants

- Default state remains disabled; missing flags, unknown module IDs, missing secrets, blank values, and provider errors all fail closed.
- The readiness helper is pure and cannot claim, heartbeat, submit, or contact a provider.
- Never put provider credentials in browser config, logs, job payloads, PR output, or test fixtures.
- A scheduler must check readiness **before** claim; checking after claim can strand a leased job.
- Do not use a fake/no-op handler to mark jobs successful.
- Do not enable Production Runtime, Login Release, paid services, or live payments as part of this architecture work.

## Verification boundary

`node scripts/ci/test-provider-readiness.mjs` tests the pure readiness contract using synthetic values. It does not prove that any provider is reachable, that secrets exist in Supabase, that a scheduler is deployed, or that Production is ready.
