# Universal App Connection — all-role access update

Date: 2026-12-01
Branch: clean-rebuild-master-world-vip

## Change
- Replaced the OWNER-only connection page with a role-aware shared App Connection Center.
- Added shared client-side session verification against the server role-gate for OWNER, ADMIN and MEMBER.
- OWNER sees global integration governance panel.
- ADMIN sees assigned/scoped integration panel.
- MEMBER sees personal integration panel.
- Added a navigation link to the center from OWNER, ADMIN and MEMBER dashboards.
- Connect buttons remain disabled because real OAuth/API broker, encrypted token vault, connector registry, MCP gateway and backend authorization tests are not yet implemented.

## Security model
- OWNER controls provider approval, scopes, global connection and revocation.
- ADMIN can use only OWNER-assigned providers/scopes.
- MEMBER can connect/use only personal integrations explicitly allowed by policy.
- No role receives another role's credentials or global secrets.
- Server-side authorization and RLS are mandatory; client-side visibility is not an authorization boundary.
- No external connection, database migration, production payment or deployment was performed.

## Next
Implement server-side connector registry + RLS, OAuth broker, encrypted credential vault, per-role authorization, audit/revocation, and provider adapters. Test all three roles including cross-role denial before enabling Connect.
