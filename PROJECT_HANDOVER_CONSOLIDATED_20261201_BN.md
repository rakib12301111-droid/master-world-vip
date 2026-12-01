# MASTER WORLD VIP — একত্রিত কাজের আপডেট (১ ডিসেম্বর ২০২৬)

এই নথি GitHub, Supabase, Railway ও Vercel connector-এ এই তারিখে করা পুনঃযাচাইয়ের ফল। এটি বর্তমান source/CI evidence; live deployment বা অর্থ লেনদেনের প্রমাণ নয়।

## ১. GitHub repository
- Repository: `rakib12301111-droid/master-world-vip`
- Default branch: `main`
- Permission: Admin/Push access verified.
- PR #43 Worker Recovery Scheduler: Open, unmerged; target `clean-rebuild-master-world-vip`.
- PR #45 Wallet Atomic RPC: Open, Draft, unmerged; disposable PostgreSQL 17 runtime test passed (PR evidence).
- PR #46 Manual Bank Deposit/Withdrawal: Open, Draft, unmerged; specification only.
- PR #47 Member Wallet Balance API: Open, Draft, unmerged.
- PR #47 head commit `461fb8d189998f67005eee5fbb7b25fc9dbefdde` current Actions:
  - Supabase Config Validation run 46641709222 — SUCCESS.
  - Auth Security Source Checks run 46641709241 — SUCCESS.
- PR #47 API is read-only; no credit/debit/refund/payout and depends on PR #45 RPC migration.
- PR #43 checks previously passed on its branch, but there is no Staging deploy or live scheduler run.

## ২. Supabase — BLOCKED
- Rechecked both saved Supabase account connections; both returned `projects: []`.
- No project/database/Edge Function deployment or schema inspection is available from the current connector session.
- Do not infer Staging schema or migration presence from GitHub files.
- Owner action: ChatGPT Settings → Apps → Supabase → Reconnect; authorize the correct organization and the intended Staging project. Then re-list projects and inspect Staging read-only before any deployment.

## ৩. Worker Recovery — NOT LIVE
- PR #43 fixed Staging target recorded as `awatzrapqrteybgspqlq`.
- Before deployment, verify target identity, worker tables, `mwvip_private.recover_expired_worker_jobs`, secrets and function config in the live Staging project.
- Repository default branch is `main`, while PR #43 targets `clean-rebuild-master-world-vip`. GitHub scheduled workflows run only from the default branch. Do not retarget/cherry-pick to main until RBAC/schema differences are reconciled.
- After Staging schema verification and explicit Staging approval: deploy only the Worker Recovery function, manually test, then separately plan a safe default-branch scheduler rollout.
- No schedule is active and no Worker deployment is claimed.

## ৪. Wallet — PARTIAL SOURCE IMPLEMENTATION
- PR #45 adds service-role-only atomic ledger RPC foundations with idempotency, payout holds, BDT/USD separation and disposable PostgreSQL tests.
- PR #47 adds authenticated MEMBER-only read API, deriving member identity from the verified Supabase session.
- Missing: trusted task/reward settlement source validation and the approved payout/refund request lifecycle; live Staging migration and member-session test.
- Do not accept client-supplied amounts or award credits from screenshots/redirects.
- No live wallet balance read, credit, debit or payout was performed.

## ৫. Bank / payment providers — DESIGN ONLY
- PR #46 defines manual bank deposit/withdrawal controls; receipt is evidence only, not proof of cleared funds.
- Still required: verified business bank beneficiary, permitted operating process, request lifecycle tables/API, two-person reconciliation and Staging acceptance.
- SSLCOMMERZ/bKash/Nagad merchant approval and sandbox credentials are not connected or verified. No application, fee, payment or payout was performed.
- Crypto deposit/withdrawal stays disabled pending Bangladesh legal/compliance clearance; do not use P2P, personal-account or VPN workarounds.

## ৬. Hosting
- Railway: authenticated workspace exists; current project listing is empty. No project/service deployed. Do not create billable resources without cost/plan approval.
- Vercel: Hobby team visible, but linkedProjects and originConnections are empty. Repository linking previously failed because a GitHub Login Connection must first be added in Vercel. No project/deployment created.
- Owner action for Vercel: add GitHub Login Connection in Vercel account/team settings, then retry linking this existing repository with deployment disabled first.

## ৭. Next work order (no repeated completed checks)
1. Reconnect Supabase and verify intended Staging project/schema read-only.
2. Resolve branch/RBAC compatibility and inspect Worker Recovery SQL/RPC prerequisites.
3. With explicit Staging approval, deploy and manually test Worker Recovery; only then prepare default-branch scheduler rollout.
4. Finish trusted Wallet reward/payout lifecycle API and test in Staging after PR #45 dependency is reconciled.
5. Build manual bank request lifecycle only after business beneficiary and operating controls are confirmed.
6. Add Vercel GitHub Login Connection; link repository without deployment and review build settings.
7. Create Railway service only after owner accepts the resource plan/cost.

## Safety gates
- No Production migration, Production deployment, live payment/payout, merchant application, fee acceptance, crypto transaction, password/secret read or change occurred in this update.
- Before any Production migration: recoverable encrypted backup, successful isolated restore test, migration dry-run with `apply_migrations=no`, and separate explicit approval string `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
- Treat source CI as source/test evidence only, never as proof of live deployment or real money movement.
