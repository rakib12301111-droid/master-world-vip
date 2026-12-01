# MASTER WORLD VIP — 2026-12-01 additional Supabase access verification

## User authorization
The owner explicitly authorized using any available app connection for verification. This authorizes read-only verification attempts; it does not authorize Production migration.

## Additional checks performed
- Called Supabase `list_projects` for the connected account labelled `Primary`: returned an empty project list.
- Called Supabase `list_projects` for the connected account labelled `MASTER WORLD VIP`: returned an empty project list.
- Attempted `get_project` for target ref `arjgfuerunsxkonfkord` through the connected Supabase integration. The tool returned MCP permission error: `You do not have permission to perform this action`.
- Therefore no live SQL/table/Auth/migration-history inspection could be completed through this connector in this session.

## Status
- Target project existence/health: not independently established by this connector.
- `public.user_roles`: not verified.
- OWNER / ADMIN / MEMBER Auth mapping: not verified.
- Production migration: not applied.

## Why another random app cannot safely replace this connection
The project database and Auth data are private. A different app cannot read them without an explicitly connected and authorized account or a narrowly scoped credential supplied through a secure secret manager. Do not paste database passwords, service-role keys, access tokens, or full connection URIs into chat. Existing GitHub Actions secrets can be used by a repository workflow, but the available GitHub connector here exposes read operations and does not provide a workflow-dispatch action in this session.

## Required next step
Reconnect/reauthorize the Supabase integration using the Supabase account that owns project `arjgfuerunsxkonfkord`. After it becomes visible, run read-only schema/table checks, inspect the three Auth identities and their role rows, and run the no-apply migration preview.

## Production safety gate
No production write was attempted. The exact owner approval phrase remains required after the backup/restore evidence, live schema compatibility check, and successful no-apply preview: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
