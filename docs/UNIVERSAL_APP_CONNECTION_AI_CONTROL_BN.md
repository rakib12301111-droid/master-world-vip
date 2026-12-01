# MASTER WORLD VIP — Universal App Connection & AI Control

## লক্ষ্য
MASTER WORLD VIP-কে একটি central integration hub করা, যাতে OWNER অনুমোদিত third-party apps/services যোগ, সীমিত, পর্যবেক্ষণ ও revoke করতে পারেন। শুধু ChatGPT নয়—যে provider-এর API/OAuth/Webhook/MCP interface ও অনুমতি আছে।

## Architecture
1. Connector Registry — provider, connection owner, status, granted scopes, token expiry, last successful check, created/revoked timestamps.
2. Provider Adapters — প্রতিটি provider-এর OAuth/API implementation আলাদা adapter; GitHub, Vercel, Replit, Supabase/Neon, payment, email, storage, messaging, custom REST, webhook ও MCP।
3. OAuth Broker — Authorization Code + PKCE, exact redirect URI validation, state/nonce, minimal scopes, token refresh/revocation.
4. Credential Vault — access/refresh tokens এবং API secrets শুধু server-side encrypted storage-এ; browser, Git repository, client logs বা handover-এ নয়.
5. MCP Gateway — MASTER WORLD VIP-এর approved tools/resources AI clients-কে expose করবে; inbound token audience/scope validation এবং per-tool authorization বাধ্যতামূলক।
6. Audit & Control — OWNER-only connect/disconnect, approval, usage history, error logs, per-connection kill switch ও rotation/revocation.
7. Role boundaries — OWNER সব connection পরিচালনা করবেন; ADMIN কেবল OWNER-প্রদত্ত নির্দিষ্ট app/scope ব্যবহার করবেন; MEMBER default-এ কোনো integration credential বা control access পাবেন না।

## Universal compatibility rule
সব অ্যাপ সরাসরি বা একই পদ্ধতিতে যুক্ত করা সম্ভব নয়। Provider-কে API, OAuth, webhook, SDK বা MCP interface দিতে হবে এবং account owner-কে permission দিতে হবে। Provider API না দিলে browser automation দিয়ে নিরাপদ/স্থিতিশীল integration নিশ্চিত করা যায় না। ChatGPT-কে MASTER WORLD VIP control করতে হলে ChatGPT-এর supported connector/app flow-তে MASTER WORLD VIP MCP endpoint আলাদাভাবে authorize করতে হবে; website নিজে ChatGPT-কে নিয়ন্ত্রণ করতে পারে না।

## Required backend endpoints (implementation plan)
- GET /api/integrations/providers — available provider catalog
- POST /api/integrations/:provider/connect — start OAuth or API-key setup
- GET /api/integrations/:provider/callback — validate state and exchange code
- GET /api/integrations — OWNER-visible connection registry
- POST /api/integrations/:id/test — least-privilege connection health check
- POST /api/integrations/:id/revoke — revoke token and disable adapter
- POST /api/mcp — authenticated MCP tool gateway

## Security requirements
- OAuth 2.1 / Authorization Code + PKCE (S256); HTTPS only; exact redirect URI; state verification.
- Never pass an inbound MCP token through to a downstream provider. Use separately issued provider tokens.
- Validate token issuer, audience, expiry, scope and user/role on every request.
- Require explicit OWNER consent; show provider, scopes and actions before authorization.
- Encrypt tokens at rest with managed server-side key; redact logs; rotate/revoke credentials.
- Idempotency and signed webhook validation for payment/event callbacks.
- Payment actions remain sandbox-first; no live charge, refund, payout or wallet credit without independent verification and explicit approval.
- Rate limits, per-provider quotas, audit trails, disconnect/incident kill switch.

## Current delivery status (2026-12-01)
- Added OWNER-only UI scaffold at app/owner/integrations.html.
- Added navigation from OWNER dashboard.
- Real provider OAuth/API adapters, encrypted token vault, database registry, MCP gateway and end-to-end provider tests are NOT implemented yet.
- No external app has been connected by this change; no production data, payments, database schema or deployment was changed.
- Next: implement registry schema + secure server-side OAuth broker and first provider adapter in a non-production/test environment; then test revoke, scopes, audit and role isolation before enabling any live connector.
