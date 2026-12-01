# MASTER WORLD VIP — Priority Automatic Work, Ads & Role Policy
**তারিখ:** ১ ডিসেম্বর ২০২৬  
**Target repository:** `rakib12301111-droid/master-world-vip`  
**Working branch:** `clean-rebuild-master-world-vip`

## Owner-approved priority order
1. **24/7 Automatic Work System** — সর্বোচ্চ অগ্রাধিকার। Customer order intake, AI processing, smart assignment, queue/worker health, retries, quota, server health, error logs and automated reporting.
2. **App Ads & Revenue System** — দ্বিতীয় অগ্রাধিকার। Ad network connection, placements, policy-compliant delivery, impression/click validation, conversion reconciliation and settled payout reporting.
3. **In-App Purchases & Subscriptions** — packages, checkout, renewals, cancellations, refunds and server-verified entitlements.
4. **Universal App Connection Center** — GitHub, Replit, Vercel, Supabase, payment gateways (SSLCOMMERZ, bKash, Nagad), ad networks, communication, storage and approved custom APIs/MCP.

## Exact role policy

| Capability | OWNER | ADMIN | MEMBER |
|---|---|---|---|
| All app connections | Full control | Only OWNER-assigned permissions | No access |
| Automatic Work | Full control | Operate within assigned scope | Approved use only; active verified Paid Plan required |
| Ads System | Full control | Operate within assigned scope | View ads only |
| Revenue reports | Full | Limited | Own account only |
| Payment control | Full | Only OWNER-assigned permissions | Own payments only |

Additional rules:
- The designated Admin's Free Plan is not transferable to Members. Members need an active, verified Paid Plan before using Automatic Work.
- ADMIN cannot grant themselves additional permissions, add global providers, or access OWNER-only secrets.
- MEMBER cannot access the app-connection center or platform credentials.
- Payments, refunds, balances and revenue must be backed by server-verified ledger records.

## Ads revenue safety
An ad click or impression is not itself earned revenue. Do not credit revenue until the ad network's invalid-traffic/policy checks, conversion reconciliation and settled payout are verified. Never simulate clicks, impressions, conversions or earnings.

## Changes made in this update
- Updated OWNER dashboard with Automatic Work and App Ads as the first two priority modules; added purchase/subscription, app connections, role control, orders, ledger and security panels.
- Updated ADMIN dashboard to show Automatic Work operations and Ads operations within OWNER-assigned scope, with limited plan, revenue and payment access.
- Updated MEMBER dashboard to show approved Automatic Work (Paid Plan required), ads viewing, own subscription, tasks and own wallet/payment records; removed MEMBER app-connection access.
- Updated App Connection Center with the priority modules, exact role matrix and Ads Networks category.
- Updated connection-center access logic to allow OWNER and ADMIN only; MEMBER is denied access and cannot connect apps.
- Connect controls remain disabled until secure provider adapters, encrypted token storage, server-side permission checks, audit logging and tests are implemented.

## Verification status and limitations
- GitHub source writes completed on `clean-rebuild-master-world-vip`.
- This update is a dashboard/interface and policy correction, **not** proof that provider connections, live ads, automatic work execution, subscriptions, payments or revenue settlement are operational.
- Replit app discovery previously returned no accessible app; no Replit Agent app was available to update.
- No Production migration, live payment, ad account change or public deployment was performed.
- Next engineering work: implement and test backend permission enforcement and provider adapters, starting with Automatic Work and Ads; only then enable Connect/operational controls.