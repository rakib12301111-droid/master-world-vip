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


## ADMIN special AI assistant policy (2026-12-01)
- ADMIN may submit advice, natural-language instructions and task requests to the MASTER WORLD VIP AI assistant.
- The assistant should analyze requests, propose a safe plan, and execute supported tasks only through apps/providers and scopes explicitly assigned by OWNER.
- ADMIN can monitor task status, outputs, errors and audit history for their assigned scope.
- ADMIN cannot grant itself permissions, access OWNER credentials, override OWNER policy, or use another role’s connections.
- Separate explicit approval is required before payments, payouts, wallet credits, destructive data changes, production migrations/deployments, or other high-impact actions.
- This commit records the product policy and UI scaffold only. The AI task runner, backend authorization, provider adapters, audit pipeline and end-to-end tests are still pending; no AI task execution is live.


## MASTER WORLD VIP Central AI Operations System — product requirement (2026-12-01)

### Product objective
This is not merely an ADMIN chatbot. Build one central, app-wide AI operations system that is available throughout the MASTER WORLD VIP application and can understand, advise on, monitor and operate the application within the signed-in user's authorized role and scope.

### App-wide presence
The assistant must be accessible consistently from every major module and screen, including dashboards, member management, customer orders, Auto Work, wallet, payments, reports, notifications, settings and integrations. Use one shared assistant experience and a consistent task history so users do not lose context when navigating between modules.

### Required capabilities
- Understand the current screen/module and relevant, permission-filtered application state.
- Give evidence-based recommendations using current records, system health, policy and task results; distinguish verified facts from estimates and unknowns.
- Explain the recommended next action and its reason, expected impact, risk and required permission.
- Create and execute supported tasks through approved server-side tools/connectors; show queued, running, completed, failed and approval-required states.
- Verify outcomes after execution, report exact results and errors, and avoid claiming success without read-back evidence.
- Maintain task history, audit trail, retry safety/idempotency and clear escalation when uncertain or blocked.
- Support Bengali-first natural-language instructions, with simple explanations and actionable next steps.

### Role and authority boundaries
- OWNER: global policy, provider approval, role grants, system configuration, sensitive approvals and oversight.
- ADMIN: app-wide operational assistance only within OWNER-assigned modules, providers, data and scopes; may advise and request work but cannot expand own authority.
- MEMBER: personal dashboard, own orders, own wallet view and explicitly permitted member features only; no access to other members' private data, platform secrets or privileged controls.
- Every action must be authorized again on the server at execution time. Client-side role visibility is never sufficient authorization.

### Quality and safety acceptance gates
- No promise of perfect or error-free AI. Use deterministic validation, permission checks, tests, monitoring and human approval for high-impact actions.
- Never invent records, balances, payment status, customer orders, earnings or completed work. Cite/identify the source record or system evidence in the task result.
- Read-only diagnosis by default. Require explicit confirmation for payments, payouts, wallet credits/debits, destructive actions, production migrations/deployments, permission changes and external messages with material impact.
- Use sandbox/test mode for payment-provider validation until separately approved.
- Enforce least privilege, encrypted server-side secrets, RLS/server-side authorization, audit logs, revocation, rate limits, abuse controls and safe failure behavior.
- Test OWNER, ADMIN and MEMBER separately, including cross-role denial, prompt-injection resistance, unauthorized tool-call denial, duplicate-task prevention and recovery from provider failures.
- A task is complete only after post-action verification; otherwise report pending/failed/partially completed honestly.

### Delivery status
This section records the required product scope and acceptance criteria only. The app-wide assistant UI integration, central task orchestration service, model/tool policy layer, server-side permission enforcement, module adapters, task database, audit pipeline, monitoring and end-to-end security/quality tests remain to be implemented and verified. No claim is made that whole-app AI operation is live.
