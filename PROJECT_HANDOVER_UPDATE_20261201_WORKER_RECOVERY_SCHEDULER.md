# MASTER WORLD VIP — ১ ডিসেম্বর ২০২৬ কাজের আপডেট

Branch: `fix/staging-worker-recovery-scheduler-20261201`
Base: `clean-rebuild-master-world-vip`
Base commit: `de4adff1f92f2a890f955375e719210b9f1268b3`

## Staging project identity — পূর্বের Dashboard evidence অনুযায়ী নিশ্চিত

- আসল Staging project: `awatzrapqrteybgspqlq`, Dashboard project name `MASTER-WORLD-VIP-STAGING`।
- `arjgfuerunsxkonfkord` হলো নতুন Rebuild DB/work target; পূর্বের নথিতে একে Staging হিসেবে নিশ্চিত করা হয়নি।
- তাই deploy guard, scheduler URL allowlist এবং বাংলা setup guide-এ target `awatzrapqrteybgspqlq` করা হয়েছে।
- Supabase connector project listing এই সেশনে খালি ফল দিয়েছে; বর্তমান Dashboard status/secret উপস্থিতি সরাসরি পুনরায় যাচাই করা যায়নি। পূর্বের Dashboard evidence-ই environment পরিচয়ের ভিত্তি।

## এই পরিবর্তনে বাস্তবে যা করা হয়েছে

1. `supabase/functions/worker-recover-expired/index.ts`
   - OWNER/ADMIN-এর Supabase session + `user_roles` verification আগের মতো রাখা হয়েছে।
   - Scheduled invocation-এর জন্য পৃথক `WORKER_RECOVERY_SCHEDULER_SECRET` header path যোগ হয়েছে।
   - Secret comparison constant-time; secret কমপক্ষে 32 characters না হলে scheduler path authorize হবে না।
   - Scheduler credential ভুল হলে request fail-closed; ordinary user path-এ valid Supabase session এবং OWNER/ADMIN role বাধ্যতামূলক।
   - Service-role key source, request, response বা logs-এ প্রকাশ করা হয় না।

2. `supabase/config.toml`
   - কেবল `worker-recover-expired`-এর platform JWT pre-check বন্ধ; কারণ function handler নিজেই scheduler secret অথবা Supabase session + OWNER/ADMIN role যাচাই করে।
   - অন্যান্য Edge Function-এর `verify_jwt` অপরিবর্তিত।

3. নতুন workflow:
   - `.github/workflows/deploy-worker-recovery-staging.yml`: manual-only, exact confirmation string, fixed project-ref guard; শুধু Recovery Edge Function deploy করবে; SQL migration চালাবে না।
   - `.github/workflows/staging-worker-recovery-scheduler.yml`: প্রতি ৫ মিনিটে bounded recovery call, overlapping run নিষিদ্ধ, exact Staging URL/secret validation, public anon key-এর `apikey` header এবং JSON response check।
   - GitHub scheduled workflow কার্যকর হতে হলে workflow-টি repository default branch-এ merge/enable থাকতে হবে; feature branch-এ থাকা অবস্থায় schedule শুরু হবে না।

4. বাংলা setup guide:
   - `docs/STAGING_WORKER_RECOVERY_DEPLOY_AND_SCHEDULER_BN.md`

## সর্বশেষ Validation

- Worker Edge Function Static Type Check: **PASS** — Run #46629633701: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46629633701
- Auth Security Source Checks + disposable PostgreSQL Auth/RLS/Auto Work entitlement tests: **PASS** — Run #46629894131: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46629894131
- Supabase CLI Config Validation: **PASS** — Run #46629894095: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46629894095
- আগের disposable PostgreSQL Worker Retry/Expired Lease Recovery: **PASS** — https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626670831
- উপরের PASS-গুলো আগের code revision-এর validation। Staging target পরিবর্তন ও scheduler header সংশোধনের পর নতুন PR checks এখনও সম্পন্ন হয়নি।

## Validation

- Worker Edge Function Static Type Check: **PASS** — Run #46629633701: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46629633701
- Auth Security Source Checks + disposable PostgreSQL Auth/RLS/Auto Work entitlement tests: **PASS** — Run #46629894131: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46629894131
- Supabase CLI Config Validation: **PASS** — Run #46629894095: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46629894095
- পূর্ববর্তী disposable PostgreSQL Worker Retry/Expired Lease Recovery PASS: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46626670831
- এগুলো branch/source ও disposable test validation; Staging deployment বা live scheduler run নয়।

## Deploy/Scheduler-এর আগে প্রয়োজনীয় Owner configuration

- GitHub Actions secrets: `SUPABASE_ACCESS_TOKEN`, `STAGING_PROJECT_REF`, `STAGING_SUPABASE_URL`, `STAGING_WORKER_RECOVERY_SCHEDULER_SECRET`, `STAGING_SUPABASE_ANON_KEY` (public API key only; never service-role).
- Supabase Edge Function secret: `WORKER_RECOVERY_SCHEDULER_SECRET` — GitHub-এর scheduler secret-এর সঙ্গে একই random value।
- Project ref/URL সত্যিই Staging, Production নয়—Dashboard-এ যাচাই করতে হবে। Workflow fixed ref guard ব্যবহার করে; mismatch হলে deploy/scheduler বন্ধ থাকবে।
- Staging database-এ reviewed worker migration এবং `mwvip_private.recover_expired_worker_jobs` RPC আগে থেকেই থাকতে হবে। এই workflow কোনো migration apply করে না।

## বর্তমান বাস্তব বাধা

- Deployment workflow-টি PR branch-এ আছে; GitHub Actions dispatch connector এখানে উপলভ্য নয়, তাই manual workflow চালানো যায়নি।
- Five GitHub secrets এবং matching Supabase Edge Function secret-এর উপস্থিতি যাচাই করা যায়নি; কোনো secret value পড়া/পরিবর্তন করা হয়নি।
- Scheduler-এর cron schedule default branch-এ merge না হওয়া পর্যন্ত সক্রিয় হবে না। PR merge করা হয়নি।
- Staging DB-তে recovery RPC/migration-এর live presence যাচাই করা হয়নি; কোনো migration apply করা হয়নি।

## এখনো অসম্পন্ন / বাহ্যিক blocker

### Payment provider adapters
- Provider-neutral atomic payment RPC ও disabled method catalog source-এ আছে; disposable tests-এ duplicate/idempotency, amount mismatch এবং service-role-only boundary পরীক্ষা হয়েছে।
- SSLCOMMERZ, bKash, Nagad-এর provider-specific initiate API, signature/webhook verification ও provider-side transaction query এখনও deploy করা হয়নি।
- Merchant sandbox account, current integration pack/API version এবং sandbox credentials ছাড়া live provider contract সঠিকভাবে validate করা যাবে না।
- OWNER আগে SSLCOMMERZ-এর ৳25,500 one-time setup fee-তে সম্মতি দেননি। কোনো paid registration/plan গ্রহণ করা হবে না।
- Trust Wallet network/token নির্বাচন deferred; এখন কোনো chain ধরে নেওয়া হয়নি।

### SMTP / MEMBER invitation
- Supabase Custom SMTP, verified sender/domain ও provider DNS verification Owner Dashboard-এ configure করা বাকি।
- MEMBER invitation আগের HTTP 429 rate-limit blocker-এ আটকে ছিল; SMTP delivery PASS না হওয়া পর্যন্ত invitation retry নয়।
- Invitation গ্রহণ ও Member-এর নিজস্ব password setup-এর পরেই live Member login test সম্ভব।

### Three-role live login
- OWNER/ADMIN mapping আগে read-back verified; MEMBER Auth user/invitation অনুপস্থিত ছিল।
- তিনজনের invitation acceptance/password setup, live positive login এবং cross-role negative permission tests সম্পন্ন হয়নি।
- `authReleaseEnabled` সব role test PASS না হওয়া পর্যন্ত disabled থাকবে।

### Production safety
- কোনো Production migration apply হয়নি।
- কোনো real payment, payout বা production Edge Function deploy হয়নি।
- এই branch-এর deployment workflow manual-only এবং fixed target guard-যুক্ত; owner configuration ও Staging target verification ছাড়া deploy করা যাবে না।

## পরবর্তী নির্দিষ্ট পদক্ষেপ

1. নতুন branch commit-এর PR checks PASS নিশ্চিত করা।
2. `MASTER-WORLD-VIP-STAGING` Dashboard-এ `awatzrapqrteybgspqlq` এবং required secrets/RPC যাচাই।
3. GitHub Actions-এর **Deploy Worker Recovery API to Staging** manual workflow চালিয়ে HTTP/deploy result যাচাই; তারপর Scheduler manual run করে HTTP 200 + `success=true, trigger=scheduler` প্রমাণ সংগ্রহ।
4. Workflow default branch-এ enable হওয়ার পর consecutive five-minute runs, retry, exhausted lease, heartbeat এবং duplicate lease safety পর্যবেক্ষণ।
5. SMTP provider + sender verification শেষে শুধু missing MEMBER invitation একবার পাঠানো।
6. তিনটি Role-এর live login/permission test।
7. Provider sandbox credentials/API version পাওয়া গেলে পৃথক SSLCOMMERZ, bKash, Nagad adapter implement ও sandbox test।

Production migration এবং real payment চালু করার জন্য আলাদা, স্পষ্ট OWNER approval বাধ্যতামূলক।


## ১ ডিসেম্বর ২০২৬ — সর্বশেষ পুনঃযাচাই (PR head 96e137b4660b823df5dc4cc2da9122329553a48b)

- Auth Security Source Check: **PASS**, run #46630503286.
- Disposable PostgreSQL Auth/RLS/Auto Work entitlement tests: **PASS**, run #46630503286.
- Supabase CLI Config Validation: **PASS**, run #46630503241.
- Latest test run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46630503286
- Config validation: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46630503241

## Default-branch safety review

- Repository default branch is `main`.
- `clean-rebuild-master-world-vip` and `main` are **diverged**: clean-rebuild is 297 commits ahead and 31 behind main.
- Directly retargeting/merging PR #43 to `main` would include a very large unrelated rebuild diff; this is not a safe scheduler-only activation path.
- Main currently does not contain `supabase/functions/worker-recover-expired/index.ts`, the new customer-order/worker migration, or the new recovery scheduler workflow. Copying only the cron workflow would therefore call an endpoint that is not deployed from main and may lack its required RPC.
- PR #43 remains open and unmerged against `clean-rebuild-master-world-vip`. No merge or branch retarget was performed.

## Live status — unchanged

- No Staging deployment, no live scheduler HTTP response, no secret changes, and no database migration.
- The five-minute cron is **not active** because the workflow is not on the default branch.
- Next safe technical step: reconcile the rebuild branch with `main` deliberately (preserving the new app and required migrations), then re-run checks before enabling the scheduled workflow. Until then, keep scheduler disabled.


## ১ ডিসেম্বর ২০২৬ — Owner-এর পরবর্তী কাজের নির্দেশ অনুযায়ী পূর্ণতা-পরীক্ষা

### Latest PR checks (নতুন handover commit-এর আগের code head)
- Auth Security Source Check: **PASS**.
- Disposable PostgreSQL Auth/RLS/Auto Work entitlement: **PASS**.
- Run #46631169384: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46631169384
- Supabase CLI Config Validation: **PASS**, run #46631169358: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46631169358

### Main বনাম clean rebuild — schema incompatibility পাওয়া গেছে
- Branch comparison: clean rebuild 297 commits ahead এবং main 31 commits behind; status diverged.
- Main-এর পুরোনো RBAC migration `public.app_user_roles` table এবং lowercase role values (`owner/admin/member`) ব্যবহার করে।
- Clean rebuild-এর role foundation `public.user_roles` table এবং uppercase values (`OWNER/ADMIN/MEMBER`) ব্যবহার করে।
- Worker claim/recovery SQL এবং Edge Functions clean rebuild-এর `public.user_roles` schema-র ওপর নির্ভরশীল।
- অতএব শুধু recovery workflow/function main-এ কপি বা PR #43-কে main-এ retarget করা নিরাপদ নয়; তা runtime role-check mismatch ঘটাতে পারে। 297-commit diff-সহ merge করা হয়নি।
- Supabase connector দিয়ে Staging ও rebuild project details পড়ার চেষ্টা permission denied; project list-ও খালি। তাই live project schema, applied migration বা secrets যাচাই করা যায়নি।

### Member Wallet — code audit correction
- `20261201120000_customer_order_worker_wallet.sql`-এ `wallet_ledger`, `admin_profit_ledger`, `refund_reserve_ledger` tables, RLS, append-only triggers আছে।
- এই migration-এ `INSERT INTO public.wallet_ledger` বা Member balance credit/debit RPC পাওয়া যায়নি।
- তাই ledger schema তৈরি থাকা মানেই Member Wallet transaction functionality complete নয়। Atomic task-reward credit, refund credit, payout hold/release, idempotency and balance read RPC/Edge Function + disposable tests এখনও দরকার।
- Provider-specific SSLCOMMERZ/bKash/Nagad initiate, signature/webhook and transaction-query adapters এখনও নেই; payment methods disabled-ই থাকবে। Trust Wallet network/token not selected.

### Role login / invitations
- Handover-এর সর্বশেষ recorded live result অনুযায়ী OWNER ও ADMIN mapping verified; MEMBER Auth user missing due HTTP 429 invite limit.
- MEMBER invitation acceptance/password, live three-role positive sign-in and cross-role negative permission tests এখনও pending.
- Current connector cannot read secrets or project state and has no workflow-dispatch action; তাই invitation বা live test চালানো হয়নি।

### Live deploy status
- Staging deploy: **NOT RUN**.
- Five-minute scheduler: **NOT ACTIVE**.
- No secrets changed, no migration applied, no Production change.
- Safe next sequence: (1) agree on one canonical schema/project and reconcile RBAC naming before any branch merge; (2) grant/re-establish Supabase project access and confirm staging migration/RPC; (3) deploy to Staging only and collect HTTP evidence; (4) enable schedule on default branch only after manual test; (5) implement/test wallet transaction RPC; (6) finish MEMBER invite and three-role live tests; (7) sandbox adapters only after merchant sandbox credentials/API docs are supplied.

No Production migration, live payment, payout, or paid provider setup is authorized by this handover.


## ১ ডিসেম্বর ২০২৬ — Scheduler security helper regression tests

- `supabase/functions/worker-recover-expired/security.ts` নতুন pure helper: constant-time secret comparison, minimum 32-character matching scheduler secret, এবং strict integer batch-size validation (default 100; 1..500)।
- `security_test.ts` Deno tests invalid/missing/short/mismatched secret, Unicode comparison, batch boundaries, fractional/NaN/Infinity/string/boolean/null/object values reject করে।
- Worker Recovery handler এখন shared helper ব্যবহার করে; batch_size boolean বা numeric string-কে integer হিসেবে silently accept করবে না।
- CI workflow-এ `deno test supabase/functions/worker-recover-expired/security_test.ts` যোগ হয়েছে।
- Latest Worker Edge Functions Static Type Check + unit tests: PASS, run #46655320955.
- Auth Security + disposable PostgreSQL checks: PASS, run #46655333612.
- Supabase CLI config validation: PASS, run #46655333730.
- These are code/unit/disposable DB checks, not a live Staging HTTP request. No Staging deploy, secret write, migration, scheduler activation or payment occurred.
