# MASTER WORLD VIP — Automatic Worker Engine (Free MVP)

## Scope
Authenticated server-side deterministic task processor for text cleanup, Unicode-aware word counts, and small CSV summaries. It uses no paid AI API and makes no external network requests.

## Security
- Supabase JWT is required (verify_jwt=true).
- Checks Auth Release and canonical user_roles.
- ADMIN requires the OWNER-granted work.read scope.
- Request payloads are limited to 32 KB; only allowlisted task types are accepted.
- Results are returned to the caller and are not persisted.
- No Customer Order, payment, wallet, profit, or settlement records are read or changed.

## Limits and next phase
This is a live-capable MVP endpoint, not a scheduled queue consumer. It does not autonomously discover or execute arbitrary internet tasks. The existing production Worker Claim path still requires an active verified Paid entitlement and an assigned, funded order. A scheduler, durable task specification, and separately approved production queue integration remain future work.
