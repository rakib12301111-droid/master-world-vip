# MASTER WORLD VIP — ১ ডিসেম্বর ২০২৬ কাজের আপডেট

Branch: `fix/staging-worker-recovery-scheduler-20261201`
Base: `clean-rebuild-master-world-vip`
Base commit: `de4adff1f92f2a890f955375e719210b9f1268b3`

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
   - `.github/workflows/staging-worker-recovery-scheduler.yml`: প্রতি ৫ মিনিটে bounded recovery call, overlapping run নিষিদ্ধ, URL/secret validation এবং JSON response check।
   - GitHub scheduled workflow কার্যকর হতে হলে workflow-টি repository default branch-এ merge/enable থাকতে হবে; feature branch-এ থাকা অবস্থায় schedule শুরু হবে না।

4. বাংলা setup guide:
   - `docs/STAGING_WORKER_RECOVERY_DEPLOY_AND_SCHEDULER_BN.md`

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

1. Run #46629633701-এর final result পরীক্ষা; FAIL হলে exact compiler error সংশোধন।
2. Supabase Dashboard-এ target project Staging কি না যাচাই এবং required secrets configure করা।
3. Manual Staging deploy; তারপর scheduler workflow manual run করে HTTP 200 + `success=true, trigger=scheduler` প্রমাণ সংগ্রহ।
4. Workflow default branch-এ enable হওয়ার পর consecutive five-minute runs, retry, exhausted lease, heartbeat এবং duplicate lease safety পর্যবেক্ষণ।
5. SMTP provider + sender verification শেষে শুধু missing MEMBER invitation একবার পাঠানো।
6. তিনটি Role-এর live login/permission test।
7. Provider sandbox credentials/API version পাওয়া গেলে পৃথক SSLCOMMERZ, bKash, Nagad adapter implement ও sandbox test।

Production migration এবং real payment চালু করার জন্য আলাদা, স্পষ্ট OWNER approval বাধ্যতামূলক।
