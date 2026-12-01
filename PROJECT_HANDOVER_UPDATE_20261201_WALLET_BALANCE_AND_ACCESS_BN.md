# MASTER WORLD VIP — ১ ডিসেম্বর ২০২৬ হালনাগাদ হ্যান্ডওভার

## এই আপডেটে যাচাইকৃত অবস্থা

### Member Wallet Balance API — PR #47
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/47
- Branch: `feat/member-wallet-balance-read-api-20261201`
- নতুন Edge Function: `supabase/functions/member-wallet-balance/index.ts`
- কাজ: Supabase Auth bearer session যাচাই; `public.user_roles` থেকে MEMBER role যাচাই; wallet user ID কেবল verified session থেকে নেওয়া; service-role-only `mwvip_private.get_member_wallet_balances` RPC দিয়ে BDT/USD ledger balance read-only দেখানো।
- `supabase/config.toml`-এ JWT verification enabled রেখে function register করা হয়েছে।
- কোনো write/credit/debit/payout action নেই।
- GitHub Actions:
  - Auth Security Source Checks: PASS — https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46639048372
  - Supabase Config Validation: PASS — https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46639048362
- PR খোলা ও Draft; merge হয়নি। এই CI ফলাফল live Supabase deployment বা real member data test নয়।
- এটি PR #45-এর wallet RPC migration-এর ওপর নির্ভরশীল; PR #45 এখনও আলাদা খোলা PR। target Staging-এ migration presence যাচাই হয়নি।

### Worker Recovery Scheduler — PR #43
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/43
- Branch: `fix/staging-worker-recovery-scheduler-20261201`
- Auth Security Source Checks এবং Supabase Config Validation-এর সংশ্লিষ্ট PR checks PASS।
- PR এখনও open, unmerged; কোনো workflow dispatch/deploy করা হয়নি।
- GitHub schedule event কেবল repository default branch-এ থাকা workflow থেকে কার্যকর হয়। PR-এর base `clean-rebuild-master-world-vip`, কিন্তু repository default branch `main`; অতএব PR merge হলেই cron নিশ্চিতভাবে চালু হবে না।
- Worker Recovery workflow-এর fixed Staging target `awatzrapqrteybgspqlq`; deployment-এর আগে live Dashboard-এ target identity, RPC/schema, secrets এবং environment যাচাই আবশ্যক।
- Supabase access ও GitHub Actions dispatch permission অনুপস্থিত থাকায় live Staging deployment এবং five-minute scheduler চালু করা যায়নি।
- কোনো Production migration/function পরিবর্তন করা হয়নি।

### Manual Bank Deposit / Withdrawal — PR #46
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/46
- Draft, open, unmerged; design specification only.
- Bank deposit: member receipt is evidence only; actual business bank statement credit must be checked before funding.
- Bank withdrawal: verified same-name beneficiary, idempotent payout hold, approval separation, bank reference reconciliation, exact hold release on failure.
- Real bank beneficiary, approved operating process, request lifecycle tables/API, Staging acceptance and owner approval are still required.
- No actual bank transfer, cash collection, deposit credit or payout has occurred.

### Crypto compliance hold
- Keep TRC20/BEP20/ERC20 and all crypto deposit/withdrawal controls disabled for the Bangladesh-operated service.
- Bangladesh Bank's official consolidated FEPD-2 Circular No. 09 dated 29 October 2026 reiterates the restriction on virtual-asset/virtual-currency transactions and facilitation of exchange, transfer or trading.
- Official source: https://www.bb.org.bd/mediaroom/circulars/fepd-2/oct292026fepd-209e.pdf
- This is an operational safety hold, not a legal opinion. Do not offer VPN, P2P, foreign-wallet or personal-account workarounds.

## App connection checks — ১ ডিসেম্বর ২০২৬
- Supabase connector project listing returned an empty array for both saved account connections. Database/Edge Function access is not currently available through the connector.
- Railway identity is registered and personal workspace exists, but workspace project count is 0 and project listing is empty. No worker service or project is deployed.
- Vercel team is visible on Hobby plan, but `linkedProjects` is empty.
- Attempt to link `rakib12301111-droid/master-world-vip` to Vercel as a project with deployment disabled was rejected: Vercel requires adding a GitHub Login Connection first. No Vercel project was created and no deployment occurred.
- To proceed with Vercel, the owner must add a GitHub Login Connection in Vercel's account/team settings, then the repo link can be retried.
- No service billing upgrade or paid resource was created.

## Next safe sequence
1. Owner reconnects Supabase and authorizes the intended Staging project; re-list projects and inspect schema/migration/RPC read-only.
2. Confirm whether the Staging DB already contains `mwvip_private.recover_expired_worker_jobs` and the reviewed worker tables. Do not infer from source files.
3. After live schema verification and explicit Staging approval, deploy only Worker Recovery to the exact Staging project, manually test one invocation, then enable scheduler only from the repository default branch after reviewing branch/schema compatibility.
4. Continue Wallet API source tests and integrate it only after PR #45 migration dependency is reconciled and Staging schema is verified.
5. Implement manual bank request lifecycle/API only after business beneficiary and permitted collection/payout procedure are verified; do not enable receipt-only automatic credits.
6. Add GitHub Login Connection in Vercel; retry repository link without deployment first, then review build settings before any deployment.
7. Create a Railway project/service only after owner confirms the intended billing/resource plan. Workspace currently has no project.

## Explicit non-completions
- No Supabase deployment or database migration.
- No live scheduler activation.
- No bank/MFS payment or payout.
- No merchant account application, fee acceptance, or provider credentials.
- No crypto transactions or activation.
- No Vercel project/deployment and no Railway project/service.
- No secrets or passwords read, copied, or changed.
