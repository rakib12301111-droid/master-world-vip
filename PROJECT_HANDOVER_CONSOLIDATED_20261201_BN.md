# MASTER WORLD VIP — একত্রিত কাজের আপডেট (১ ডিসেম্বর ২০২৬)

এই নথি GitHub, Supabase, Railway ও Vercel connector এবং ব্যবহারকারীর Supabase Dashboard SQL Editor থেকে পাওয়া প্রমাণের ভিত্তিতে আপডেট করা হয়েছে। এটি source/CI ও read-only database evidence; live deployment বা অর্থ লেনদেনের প্রমাণ নয়।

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

## ২. Supabase — Dashboard read-only verification (১ ডিসেম্বর ২০২৬)
- User confirmed project ref: `arjgfuerunsxkonfkord` (Dashboard label: `rakib12301111-droid's Project`; region `ap-southeast-2`; Free plan). The user selected this project for `MASTER-WORLD-VIP-NEW`. Do not confuse it with earlier intended Staging ref `awatzrapqrteybgspqlq`.
- `information_schema.tables` query returned four base tables in `public`: `owner_work_config`, `profiles`, `user_roles`, `work_entitlements`. The same query found no base tables in `mwvip_private`.
- Project-specific function query for `public` and `mwvip_private` returned exactly these four functions in `public`: `enforce_work_entitlement_policy`, `grant_verified_paid_work_entitlement`, `rls_auto_enable`, `set_designated_free_admin`. No function was returned from `mwvip_private` by that query.
- `supabase_migrations.schema_migrations` has columns `version`, `statements`, `name`.
- Read-only migration history query returned two rows:
  - version shown by SQL Editor: `2026120109000`; name `work_entitlement_foundation`.
  - version shown by SQL Editor: `2026113012000`; name `secure_role_auth_foundation`.
- These two migrations are recorded as applied in the selected project's migration history. Do not rerun them. Preserve the version strings exactly as displayed; verify full version values later if migration tooling requires exact identifiers.
- Wallet Atomic RPCs `mwvip_private.post_member_wallet_transaction` and `mwvip_private.get_member_wallet_balances` were not found in the inspected `mwvip_private` schema (the schema had no base tables and no listed functions). Wallet ledger is therefore NOT verified as installed in this project.
- This was read-only SQL inspection only. No schema, migration, function, secret, deployment, payment or payout was changed.
- Important scope: this verifies the project selected by the user, not the separate earlier Staging project `awatzrapqrteybgspqlq`. Confirm environment/target before any deployment.

## ৩. Worker Recovery — NOT LIVE
- PR #43 fixed Staging target recorded as `awatzrapqrteybgspqlq`.
- The inspected project `arjgfuerunsxkonfkord` has no `mwvip_private` tables/functions in the queried metadata; this does not establish whether Worker tables/functions exist in other schemas or in the separate Staging project.
- Before deployment, verify intended target identity, worker tables, `mwvip_private.recover_expired_worker_jobs`, secrets and function config in the actual Staging project.
- Repository default branch is `main`, while PR #43 targets `clean-rebuild-master-world-vip`. GitHub scheduled workflows run only from the default branch. Do not retarget/cherry-pick to main until RBAC/schema differences are reconciled.
- After Staging schema verification and explicit Staging approval: deploy only the Worker Recovery function, manually test, then separately plan a safe default-branch scheduler rollout.
- No schedule is active and no Worker deployment is claimed.

## ৪. Wallet — PARTIAL SOURCE IMPLEMENTATION
- PR #45 adds service-role-only atomic ledger RPC foundations with idempotency, payout holds, BDT/USD separation and disposable PostgreSQL tests.
- PR #47 adds authenticated MEMBER-only read API, deriving member identity from the verified Supabase session.
- The selected Supabase project did not show the PR #45 `mwvip_private` RPCs in the read-only metadata query; no wallet ledger/RPC deployment is verified there.
- Still required: reconcile the target schema, deploy/test approved migration in the intended Staging project, finish trusted task/reward settlement source validation and the approved payout/refund request lifecycle.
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
1. Confirm whether `arjgfuerunsxkonfkord` is the intended Staging environment or only the new project; keep it separate from `awatzrapqrteybgspqlq` until verified.
2. Inspect remaining Worker/Wallet objects in the actual target environment and reconcile schema/branch differences.
3. With explicit Staging approval, deploy and manually test Worker Recovery; only then prepare default-branch scheduler rollout.
4. Finish trusted Wallet reward/payout lifecycle API and test in Staging after PR #45 dependency is reconciled.
5. Build manual bank request lifecycle only after business beneficiary and operating controls are confirmed.
6. Add Vercel GitHub Login Connection; link repository without deployment and review build settings.
7. Create Railway service only after owner accepts the resource plan/cost.

## Safety gates
- No Production migration, Production deployment, live payment/payout, merchant application, fee acceptance, crypto transaction, password/secret read or change occurred in this update.
- Before any Production migration: recoverable encrypted backup, successful isolated restore test, migration dry-run with `apply_migrations=no`, and separate explicit approval string `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
- Treat source CI as source/test evidence only, never as proof of live deployment or real money movement.


## সর্বশেষ পুনঃযাচাই — ১ ডিসেম্বর ২০২৬ (পরবর্তী অনুরোধ)

- Supabase connector-এর `MASTER WORLD VIP` এবং `Primary` account link পুনরায় পরীক্ষা করা হয়েছে; উভয় ক্ষেত্রেই `projects: []`। অতএব `awatzrapqrteybgspqlq` Staging-এ live access এখনও প্রতিষ্ঠিত নয়। কোনো migration/deploy/secret পরিবর্তন করা হয়নি।
- PR #47 (authenticated read-only MEMBER Wallet balance API) এখনও OPEN, DRAFT, UNMERGED। এর head commit `53596027574cbd4a5f8a21fbd0f9ae56b2328dda`-এর Actions:
  - Supabase Config Validation run `46652264256` — SUCCESS.
  - Auth Security Source Checks run `46652264137` — SUCCESS.
- PR #47 কেবল authenticated MEMBER-এর নিজের BDT/USD balance পড়তে পারে; এটি credit/debit/refund/payout করে না। PR #45-এর wallet RPC migration target Staging-এ প্রয়োগ/যাচাই না হওয়া পর্যন্ত live API readiness দাবি করা যাবে না।
- PR #45-এর disposable PostgreSQL test run `46633485586` — SUCCESS; PR #43-এর disposable Auth/RLS + source-security run `46631169384` — SUCCESS। এগুলো live Staging deployment বা real payment evidence নয়।
- PR #43 Worker Recovery এবং PR #45 Wallet Atomic RPC এখনও OPEN/UNMERGED। PR #43-এর Staging deploy, manual HTTP 200 test ও five-minute scheduler এখনও চালু হয়নি।
- Wallet trusted task settlement/reward source validation, payout/refund request lifecycle API এবং SSLCOMMERZ/bKash/Nagad provider sandbox adapters এখনও বাকি। Merchant credentials/approval ছাড়া live payment/withdrawal চালু করা যাবে না।
- পরবর্তী নিরাপদ ক্রম: (1) Owner Supabase connector reauthorize করে intended Staging project permission দেবেন; (2) read-only schema check; (3) আলাদা Staging approval নিয়ে migration/function deploy ও acceptance test; (4) Worker manual test সফল হলে scheduler rollout; (5) provider sandbox credentials ও official integration pack পেলে provider adapters sandbox test।
- No Production migration, real payment, payout, crypto transfer, merchant application, fee acceptance, or secret update was performed.


## Supabase access retry — ১ ডিসেম্বর ২০২৬ (বর্তমান অনুরোধ)

- Known Staging project `awatzrapqrteybgspqlq`-এর project details উভয় উপলব্ধ Supabase connector link (`MASTER WORLD VIP` ও `Primary`) দিয়ে পড়ার চেষ্টা করা হয়েছে।
- উভয় প্রচেষ্টায় Supabase API `ProtocolError: You do not have permission to perform this action` দিয়েছে। আগের project-list response-ও `projects: []` ছিল।
- এটি project ID ভুল—এমন প্রমাণ নয়; connector authorization/access scope অপর্যাপ্ত। Dashboard-এ project Active থাকার আগের ব্যবহারকারী-প্রদত্ত তথ্য অপরিবর্তিত।
- কোনো SQL, migration, Edge Function deployment, scheduler, project setting, secret, payment বা payout পরিবর্তন করা হয়নি।
- পরবর্তী পদক্ষেপের জন্য Supabase Dashboard/ChatGPT connector-এ owner-কে Staging project `awatzrapqrteybgspqlq`-এ connector access পুনরায় authorize করতে হবে। Access সফল না হওয়া পর্যন্ত deploy ও live activation বন্ধ থাকবে।


## বিকল্প Hosting/connector পুনঃযাচাই — ১ ডিসেম্বর ২০২৬ (ব্যবহারকারীর বিকল্প অনুমতির পর)

- ব্যবহারকারী MASTER WORLD VIP-এর বাকি কাজ সম্পন্ন করতে বিকল্প অ্যাপ/Hosting ব্যবহারের স্পষ্ট অনুমতি দিয়েছেন। এই অনুমতি Supabase project-level authorization বা third-party credential-এর বিকল্প নয়।
- Supabase-এর উপলভ্য দুই account link (MASTER WORLD VIP, Primary) দিয়ে project listing পুনরায় পরীক্ষা: উভয় ক্ষেত্রেই projects: []।
- Railway authenticated connector-এর project listing: projects: []; কোনো Railway project/service পাওয়া যায়নি। কোনো billable resource তৈরি করা হয়নি।
- Vercel connector-এ master-world-vip নামে project search: count: 0; কোনো Vercel project/deployment নেই। পূর্বে নথিভুক্ত GitHub Login Connection বাধা এখনও প্রযোজ্য।
- GitHub repository accessible; PR #43 Worker Recovery, PR #45 Wallet Atomic RPC, PR #46 Manual Bank Deposit/Withdrawal, PR #47 authenticated read-only Member Wallet API—কোনোটিই এই যাচাইয়ে live Staging deployment হিসেবে প্রমাণিত হয়নি। PR #47 এখনও Draft/Open/Unmerged; সর্বশেষ দৃশ্যমান head 1af0876b9e94f00f4387ab9b87bddd08fe5fc579।
- বিকল্প Hosting account-এ project না থাকায় এবং Supabase project access না থাকায় অন্য Hosting-এ deploy করে Supabase-এর database/RPC/Edge Functions-এর বিকল্প live environment বানানো সম্ভব হয়নি। নতুন project/service তৈরি করা হয়নি; billing বা production-impact এড়ানো হয়েছে।
- পরবর্তী কাজ: (1) Vercel-এ GitHub Login Connection যোগ হলে existing repository link; deployment disabled রেখে build settings যাচাই; (2) Railway project/service তৈরি কেবল owner cost/plan নিশ্চিত করলে; (3) Supabase project access ফিরে এলে intended Staging-এ Wallet migration/API ও Worker deploy/test। কোনো third-party app-এ secret/password চাওয়া বা কপি করা হয়নি।
- এই আপডেটে কোনো code migration, schema write, deployment, scheduler activation, payment, payout বা Production change হয়নি।


## বিনা খরচের অগ্রগতি ও CI পুনঃযাচাই — ১ ডিসেম্বর ২০২৬

- ব্যবহারকারীর নির্দেশ: নতুন কোনো Paid Hosting, subscription বা billable resource নয়; কেবল যাচাইকৃত free-tier পথ ব্যবহার করতে হবে। এই সীমা পরবর্তী কাজেও বজায় থাকবে।
- GitHub repository public এবং GitHub Actions-এ বর্তমান PR source/runtime checks চালানো যাচ্ছে। সর্বশেষ দেখা PR #45 head `4e5260e16e9a527098c3a1ebb9b52c9c67e9ea68`: `source-security` এবং `disposable-postgres` — উভয়ই SUCCESS (run `46635419947`)।
- সর্বশেষ দেখা PR #43 head `c23c314def1436804a9ff700055db6dfdcaca7af`: `source-security`, `disposable-postgres`, এবং Supabase CLI config validation — সব SUCCESS (runs `46631929832`, `46631929817`)।
- PR #47 সর্বশেষ দৃশ্যমান head `1af0876b9e94f00f4387ab9b87bddd08fe5fc579`; আগের handover-এ নথিভুক্ত config validation ও auth source checks সফল। এই API read-only এবং PR #45 migration dependency ছাড়া live balance পড়তে পারবে না।
- এই checks GitHub-hosted disposable test database/source validation; এগুলো live Supabase Staging deployment, live Wallet API, scheduled Worker, বা real payment test নয়।
- Free hosting পুনঃযাচাই: Railway project list empty; Vercel `master-world-vip` project search count 0; Supabase connector project lists empty। তাই এই মুহূর্তে কোনো free external backend target পাওয়া যায়নি। GitHub Pages static frontend/asset hosting হিসেবে থাকতে পারে, কিন্তু persistent PostgreSQL ledger, authenticated server-side Wallet RPC, secrets, অথবা 24/7 Worker runtime-এর বিকল্প নয়।
- বিনা খরচে পরবর্তী নিরাপদ পথ: GitHub Actions disposable CI-তে migration/RPC/Worker regression tests চালিয়ে যাওয়া; GitHub Pages static frontend কাজ আলাদা রাখা; Supabase free project-এ access ফিরলে Staging migration/function deploy করা। Vercel Free/Railway Free-এ account quota/eligibility এবং connection প্রয়োজন; কোনো free service availability বা unlimited runtime ধরে নেওয়া যাবে না।
- নতুন hosting project/service তৈরি, Paid plan, billing activation, বা Production change করা হয়নি। বাস্তব Wallet/Worker/Payment completion দাবি করা হয়নি।


## Wallet regression coverage বৃদ্ধি — ১ ডিসেম্বর ২০২৬

- PR #47-এর বিদ্যমান branch feat/member-wallet-balance-read-api-20261201-এ নতুন negative-path SQL tests যোগ করা হয়েছে; আলাদা project/repository বা নতুন application তৈরি হয়নি।
- নতুন tests যাচাই করে: zero amount প্রত্যাখ্যান, unsupported currency প্রত্যাখ্যান, ADMIN/non-MEMBER wallet target প্রত্যাখ্যান, এবং কোনো outstanding payout hold না থাকলে payout release প্রত্যাখ্যান।
- Test commit: a9ff0b44897b791fbbb9f8881955e8c431a80f2b।
- Disposable PostgreSQL workflow-এ PR #47 branch trigger যোগ করা হয়েছে, যাতে পরবর্তী branch push-এ Wallet runtime test workflow চালু হয়। Workflow commit: 0d747d0abfc5c8b11709aedaa143e4890f93ec72।
- এই দুই নতুন commit-এর জন্য যাচাইয়ের সময় GitHub combined status-এ কোনো check result ফেরত আসেনি; তাই নতুন negative-path tests-কে এখনো PASS বলা হচ্ছে না। CI run সম্পন্ন হলে ফল পুনরায় যাচাই করতে হবে।
- আগের passing CI evidence কেবল আগের commit-গুলোর জন্য প্রযোজ্য; নতুন code change-এর ফল আলাদা করে যাচাই আবশ্যক।
- Live Staging access/deploy এখনো নেই। কোনো migration apply, Edge Function deploy, scheduler activation, payment, payout বা billable resource তৈরি হয়নি।
- পরবর্তী ধাপ: নতুন commit-এ disposable PostgreSQL workflow সফল করা; ব্যর্থ হলে নির্দিষ্ট SQL/test error ঠিক করে পুনরায় চালানো; এরপর Worker Recovery endpoint-এর auth/HTTP tests শক্ত করা। Default branch ও RBAC/schema divergence সমাধান না করে PR #43 scheduler merge/activate করা যাবে না।


## পরবর্তী Wallet ও Worker নিরাপত্তা পরীক্ষা — ১ ডিসেম্বর ২০২৬

### Wallet Negative-path regression — PASS
- PR #47-এর বিদ্যমান branch-এ zero amount, unsupported currency, non-MEMBER target এবং outstanding hold ছাড়া payout release প্রত্যাখ্যানের পরীক্ষা যোগ করা হয়েছে।
- Test commit a9ff0b44897b791fbbb9f8881955e8c431a80f2b; workflow branch trigger commit 0d747d0abfc5c8b11709aedaa143e4890f93ec72।
- Disposable PostgreSQL 17 workflow run #46654556647: PASS (job disposable-postgres)।
- Source Security run #46654567968 এবং Supabase Config Validation run #46654567666: PASS।
- Run link: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46654556647

### Worker Recovery request-guard tests — PASS
- PR #43-এর বিদ্যমান branch-এ scheduler secret validation এবং recovery batch-size parsing আলাদা pure helper-এ নেওয়া হয়েছে; invalid/short/mismatched secret, unicode comparison, default batch 100, range 1..500 এবং string/boolean/fractional/NaN/Infinity/null rejection test করা হয়েছে।
- Helper commit 940f33fef6735e396e05ccabd63248739aa10609; strict input validation commit f6047bd8cda83d664eedabbf2b72ad8930330325; unit test commit abcd3e95c381e56411cd2cabbdb85c46b5e096a1; CI test command commit 6139983272dd2a520c3cb9562ff99a502b6f68f3।
- Order and Worker Edge Functions Static Type Check + Deno unit tests run #46655320955: PASS।
- Auth Security Source Checks, including disposable PostgreSQL tests, run #46655333612: PASS।
- Supabase CLI Config Validation run #46655333730: PASS।
- Run links: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46655320955 ; https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46655333612 ; https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46655333730

### গুরুত্বপূর্ণ সীমা — এখনো Live নয়
- উপরোক্ত Wallet SQL এবং Worker helper tests GitHub-hosted disposable/local test context-এ PASS; এগুলো Live Supabase Staging-এর HTTP 200, deployed Edge Function, production data বা real transaction প্রমাণ করে না।
- Worker Recovery-এর actual Staging HTTP request চালানো হয়নি: Supabase project access/required secrets যাচাই করা যাচ্ছে না। Five-minute scheduler default branch-এ সক্রিয় নয়; RBAC schema divergence (`main` lowercase `app_user_roles` বনাম rebuild uppercase `user_roles`) অমীমাংসিত থাকায় merge/retarget নিরাপদ নয়।
- Wallet authenticated read API ও atomic RPC PR #47/#45 এখনও open/draft/unmerged; Live Staging migration/function deploy হয়নি।
- SSLCOMMERZ/bKash/Nagad provider-specific sandbox tests-এর জন্য merchant sandbox credentials/API pack নেই। কোনো registration fee, paid plan বা merchant application করা হয়নি। Trust Wallet/crypto disabled।
- কোনো paid service, billable resource, project creation, secret write, Staging/Production migration, real payment বা payout করা হয়নি।
- পরবর্তী নিরাপদ ক্রম: (1) main বনাম rebuild schema/RBAC reconciliation-এর আলাদা reviewed change; (2) Staging owner access পুনরুদ্ধার হলে read-only schema + secret presence check; (3) অনুমোদিত Staging deploy; (4) manual HTTP negative/positive tests; (5) HTTP PASS-এর পরে scheduler activation; (6) sandbox credentials থাকলে provider-specific contract tests।


## বিনামূল্যের বিকল্প Backend অনুসন্ধান — Neon (১ ডিসেম্বর ২০২৬)

- Supabase connector permission বাধা এড়াতে Neon Postgres একটি সম্ভাব্য বিকল্প হিসেবে চিহ্নিত; Neon plugin connection প্রস্তাব করা হয়েছে, কিন্তু ব্যবহারকারী এখনো account connection নিশ্চিত করেননি। কোনো Neon project/database তৈরি বা data migration করা হয়নি।
- Neon-এর প্রকাশিত Free plan (Nov 2026 update): সর্বোচ্চ 100 projects, প্রতি project-এ 100 CU-hours/month এবং 1 GB storage; quota অতিক্রম করলে paid plan-এ স্বয়ংক্রিয় upgrade ধরে নেওয়া যাবে না—ব্যবহার বন্ধ/সীমাবদ্ধ রেখে owner confirmation ছাড়া upgrade নয়।
- Neon Postgres একটি database বিকল্প; এটি নিজে থেকে বর্তমান Supabase Auth, Edge Functions, secrets, বা 24/7 scheduler-এর drop-in replacement নয়। Neon compute idle অবস্থায় scale-to-zero করতে পারে; তাই continuous 24/7 Worker নিশ্চয়তা দেয় না।
- কোনো Supabase data Neon-এ copy করা, schema migration, connection string/secret লেখা, বা application runtime বদলানো হবে না যতক্ষণ না Neon account/project access এবং exact free-tier limits যাচাই করে isolated Staging plan অনুমোদিত হয়।
- Neon account connection pending; পরবর্তী পদক্ষেপ: owner ChatGPT-তে Neon app connect করলে read-only account/project/quota check, তারপর শুধু free-tier staging branch বিবেচনা। কোনো card/billing/paid upgrade অনুমোদিত নয়।


## Neon Free Staging — সংযোগ ও project provision (১ ডিসেম্বর ২০২৬)

- ব্যবহারকারীর নির্দেশ অনুযায়ী Neon connector সফলভাবে সংযুক্ত হওয়ার পর account read-only পরীক্ষা: organization `Rakib`, plan `free`; শুরুতে কোনো Neon project ছিল না।
- Neon-এর official Free plan docs (last updated 2026-11-03): 100 projects; প্রতি project-এ 10 branches, 100 CU-hours/month, 1 GB Postgres storage (account-wide 20 GB), 5 GB public network transfer/month; compute 5 মিনিট নিষ্ক্রিয়তায় scale-to-zero। CU-hours/network transfer quota শেষ হলে compute suspend হয়; storage cap ছাড়ালে write block হয়—Free plan-এ automatic overage billing নেই। Source: https://neon.com/faqs/free-plan-limits-and-quotas
- Existing MASTER WORLD VIP repository-র কাজের জন্য একটি আলাদা Neon Free project তৈরি হয়েছে: `MASTER-WORLD-VIP-STAGING`; project id `bold-leaf-39432729`; region `aws-ap-southeast-1`; PostgreSQL 17; branch `staging` (`br-flat-sky-bi0vszbb`); database `master_world_vip`।
- Compute min/max 0.25 CU; configured project quota caps: 360,000 compute seconds (100 CU-hours), 5,368,709,120 network bytes (5 GiB), 1,073,741,824 logical storage bytes (1 GiB)। Usage at verification: compute 0, data transfer 0, written data 0, database tables 0. Branch describe confirmed empty `public` schema only. Console: https://console.neon.tech/app/projects/bold-leaf-39432729/branches/br-flat-sky-bi0vszbb
- প্রথম create attempt account policy-তে suspend timeout override নিষিদ্ধ হওয়ায় HTTP 412 দিয়ে ব্যর্থ হয়; retry-তে suspend timeout override বাদ দিয়ে project সফলভাবে তৈরি হয়। কোনো paid plan/billing/credit card action হয়নি।
- Neon database এখনো empty; কোনো Supabase migration, schema, user data, Auth identity, secret, connection string বা application deployment Neon-এ লেখা হয়নি। Supabase project `arjgfuerunsxkonfkord` এবং পুরোনো `awatzrapqrteybgspqlq` অপরিবর্তিত।
- Supabase migrations সরাসরি Neon-এ চালানো নিরাপদ নয়: foundation migrations `auth.users`, `auth.uid()`, `anon/authenticated/service_role` Supabase roles-এর উপর নির্ভরশীল; Neon project-এ এগুলো এখনো নেই। Fake auth schema/role বানিয়ে production auth readiness দাবি করা যাবে না। PR #45 wallet RPC migration-ও `public.wallet_ledger` ও `public.user_roles`-এর উপর নির্ভরশীল।
- Neon project provision মানে app backend migration বা 24/7 Worker চালু নয়। Neon Auth / Function / trigger / Data API configuration, Supabase Auth compatibility, app API rewiring, secure environment secrets এবং end-to-end tests এখনো বাকি। Functions support region-এ project আছে, কিন্তু কোনো Function/trigger deploy বা schedule enable করা হয়নি।
- Next safe work: (1) review and implement an explicit identity compatibility design (keep existing Supabase Auth/JWKS or consciously migrate to Neon Auth; no silent user/password migration); (2) build migration compatibility test on a disposable child branch or CI; (3) deploy only after successful isolated tests and confirm no paid quota; (4) connect existing app to Staging only after API/auth tests. No Production switch.
- No paid resource, billing activation, real payment, payout, crypto transaction, or Production migration occurred.


## Neon Free Staging — Wallet / Worker compatibility implementation (১ ডিসেম্বর ২০২৬)

- Neon connector organization `Rakib`, Free plan; project `MASTER-WORLD-VIP-STAGING` id `bold-leaf-39432729`, region `aws-ap-southeast-1`, PostgreSQL 17; default branch `staging` id `br-flat-sky-bi0vszbb`; database `master_world_vip`.
- Project quota explicitly capped: 100 CU-hours (360,000 compute seconds), 5 GiB network transfer, 1 GiB logical storage. At last verification compute/data transfer/written data all 0. No billing or paid upgrade.
- Neon staging schema applied: 12 public tables: user_roles, profiles, auth_identity_links, customer_orders, worker_jobs, task_settlements, wallet_ledger, payout_requests, payment_events, admin_profit_ledger, refund_reserve_ledger, audit_events; plus public.schema_migrations tracking `20261201170000`.
- RPCs verified in `mwvip_private`: post_member_wallet_transaction, get_member_wallet_balances, request_member_payout, review_member_payout, approve_task_settlement, claim_next_worker_job, worker_job_action, recover_expired_worker_jobs, record_verified_payment, post_admin_profit.
- Wallet design: append-only BDT/USD ledger; per-member/currency advisory lock; idempotency conflict checks; payout hold before request; bounded hold release after rejected/failed/cancelled payout; task reward requires completed job and verified/settled customer order plus OWNER/ADMIN approval. Admin commission RPC only accepts settled customer orders and calculates 20% STANDARD_BDT or 35% HIGH_VOLUME_USD.
- Worker design: member-assigned job claim with payment status gate, heartbeat/submit/fail, bounded expired-lease recovery; schedule handler source accepts only validated Neon Function Trigger delivery.
- Supabase Auth preserved as identity provider. Neon API source validates bearer token against the configured Supabase `/auth/v1/user` endpoint and uses the verified Supabase UUID to read the Neon role map. No password/token/user data copied into Neon.
- GitHub branch: `feat/neon-free-staging-wallet-worker-20261201`; Draft PR #48 to `clean-rebuild-master-world-vip`: https://github.com/rakib12301111-droid/master-world-vip/pull/48
- Source files: `neon-backend/index.mjs`, `neon-backend/package.json`, `neon-backend/README.md`, migration `supabase/migrations/20261201170000_neon_auth_wallet_worker_compat.sql`, workflow `.github/workflows/neon-staging-compatibility.yml`.
- GitHub Actions run #46657687578: SUCCESS — Node.js syntax check; migration applied to disposable PostgreSQL 17; required tables and RPC signatures verified. Link: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46657687578
- Live Neon staging table/function catalog read-only verification: 13 public tables (including schema_migrations) and 10 mwvip_private RPCs present. No imported user roles, member accounts, customer orders, wallet balances, or payment events. Exact row checks: user_roles=0, wallet_ledger=0, customer_orders=0, payment_events=0. No synthetic money tests were run against the real staging branch.
- Function deployment was attempted through the Neon function deployment connector but was blocked before an API result; therefore no deployed function URL is claimed. Neon Functions catalog is empty and trigger catalog is empty; no Function Trigger/scheduler was created or enabled.
- Authenticated routes require the intended Supabase project's exact `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` as Neon Function environment values, plus explicit trusted OWNER/ADMIN/MEMBER UUID role mapping. The repo's existing public key is for a legacy Supabase project and must not be reused for the new identity project.
- Provider-specific SSLCOMMERZ/bKash/Nagad sandbox adapters remain disabled; no provider credentials or signed sandbox evidence were available. `record_verified_payment` is a private DB primitive and is not exposed as a public endpoint. No real payment/payout was executed.
- Important: Neon database schema/RPCs and disposable CI are implemented and verified; this does not yet mean the API is deployed, Supabase Auth integration is live, worker scheduler is running, or payment providers are connected. Neon Free compute scales to zero and is not guaranteed 24/7 always-on.
- No Supabase project, Production data, old project, billing, paid service, merchant account, or real member wallet was changed.
