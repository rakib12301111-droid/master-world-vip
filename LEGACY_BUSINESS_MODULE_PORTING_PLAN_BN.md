# MASTER WORLD VIP — পুরনো Business Module নতুন Project-এ নিরাপদে যুক্ত করার পরিকল্পনা

**Target repository:** `rakib12301111-droid/master-world-vip`  
**Target branch:** `clean-rebuild-master-world-vip`  
**Target Supabase project ref:** `arjgfuerunsxkonfkord`

## Owner-এর বাধ্যতামূলক সিদ্ধান্ত

নতুন Project-এর OWNER, ADMIN ও MEMBER identity, authentication, password recovery, role assignment এবং permission architecture সম্পূর্ণ নতুনভাবে তৈরি হবে। পুরনো Project থেকে এ-সংক্রান্ত কোনো implementation বা data import করা হবে না।

### সম্পূর্ণ নিষিদ্ধ Legacy Import
নিচের কোনো কিছু পুরনো Project থেকে কপি/মাইগ্রেট করা যাবে না:
- OWNER/ADMIN/MEMBER account, Auth user ID, profile বা role assignment;
- login/signup/password recovery/session/JWT implementation;
- role tables, RBAC policies, RLS policies, permission RPC বা role-gate logic;
- পুরনো auth-নির্ভর frontend pages/scripts/config;
- পুরনো credentials, API keys, database URLs, tokens, secrets বা provider credentials;
- পুরনো member wallet balance, payout beneficiary বা unverified financial records.

নতুন Project-এর Auth/RBAC হবে একমাত্র identity and authorization source of truth. Business modules-এ role checks নতুন RBAC contract-এর মাধ্যমে নতুন করে লিখতে হবে; legacy role checks সরাসরি বহন করা যাবে না।

## যে Business Modules আলাদাভাবে মূল্যায়ন করে যুক্ত করা যেতে পারে

1. **Customer Order Portal** — customer enquiry/order, service catalogue, quote, order status, file delivery, acceptance/revision/dispute.
2. **24/7 Auto Work** — server-side queue, scheduler, workers, retry/lease/heartbeat, quality review, kill switch এবং resource limits.
3. **Wallet & Payment** — নতুন ledger schema; signed provider event verification, idempotency, refund/chargeback holds, reconciliation. পুরনো balance/transaction import নয়.
4. **Backup & Security** — encrypted backup, isolated restore validation, audit logs, rate limits, abuse/fraud checks এবং incident controls.
5. **Service Catalogue & Reporting** — বাস্তব কাজের scope, price/cost, provider permissions, acceptance criteria ও capacity যাচাই করে catalogue.

## Porting gate — প্রতিটি module-এর জন্য বাধ্যতামূলক

কোনো legacy source নতুন branch-এ আনার আগে:
1. নির্দিষ্ট source branch/commit ও file inventory নথিভুক্ত করতে হবে;
2. SQL, Edge Function, frontend ও workflow dependencies আলাদা করে পরীক্ষা করতে হবে;
3. legacy auth/RBAC/role assumptions, secret references এবং old project refs বাদ দিতে হবে;
4. নতুন schema ও নতুন authorization contract-এর জন্য implementation rewrite করতে হবে;
5. static/security tests এবং disposable database integration tests চালাতে হবে;
6. ফলাফল handover-এ commit/run evidence-সহ নথিভুক্ত করতে হবে.

একটি module-এর gate PASS না করলে সেটি নতুন Project-এ merge/deploy করা যাবে না।

## Implementation order

1. নতুন Project-এর OWNER, ADMIN, MEMBER auth/RBAC foundation আলাদাভাবে complete ও verify করা.
2. Auth-independent business module inventory ও dependency/security review.
3. Customer Order schema/API foundation.
4. Auto Work queue/worker foundation — default STOPPED; provider approval, budget ও capacity ছাড়া চালু নয়.
5. Payment/Wallet ledger — verified settled funds ছাড়া কোনো balance/earning/payout দেখানো নয়.
6. Backup/restore and monitoring integration.
7. প্রতিটি module আলাদাভাবে staging acceptance tests পাসের পর integrate করা.

## Safety boundaries

- পুরনো Production Supabase project `lztbbrzeuyjkuiyzrsxp` অপরিবর্তিত থাকবে.
- নতুন Project-এ migration apply, live deployment, payment execution বা production release-এর আগে সংশ্লিষ্ট safety gate ও পৃথক অনুমোদন লাগবে.
- 24/7 uptime, customer demand, earnings বা payouts বাস্তবে পরীক্ষা না হওয়া পর্যন্ত live/guaranteed বলা যাবে না.
- এই নথি integration plan; কোনো legacy module ইতিমধ্যে port/deploy হয়েছে—এমন প্রমাণ নয়.

## বর্তমান অবস্থা

- নতুন branch-এ fresh role/auth source আছে; migration source-only, live apply নয়.
- OWNER/ADMIN/MEMBER-এর live login ও negative permission tests এখনো independently verified নয়.
- Legacy business-module source inventory ও porting review শুরু করার জন্য এই policy স্থাপন করা হলো.
- পরবর্তী কাজ: legacy branch/file inventory তৈরি করে প্রথমে Customer Order Portal ও Auto Work-এর auth-independent source আলাদা করে review; কোনো legacy role/auth source import নয়.


## ৩০ নভেম্বর ২০২৬ — Fresh Auth source gate progress

- Expanded Auth/RBAC source test completed successfully: run `46423797663`, commit `5f44c39a5e00b4e189ffdc4334bb1a90cf102c37`.
- The test now statically checks role enum boundaries, private role-table grants/RLS, owner-only profile policies, JWT-before-role lookup, fixed CORS origin, no-store response, browser secret boundary, and disabled release controls.
- Several intermediate test commits failed due to mistakes in the test assertions themselves; these are recorded in the Auth handover. The final corrected run passed.
- **Not yet verified:** live Supabase migration, function deployment, Auth users/role assignments, 3-role sign-in, negative permission tests, and password recovery.
- Therefore OWNER/ADMIN/MEMBER login remains disabled and no business module may assume those runtime roles are already operational.
- Legacy branch inventory found candidate source branches `feature/customer-services-mvp` and `feature/customer-quote-workflow`; code-level porting has not started. Do not copy their role/auth assumptions. The next integration work must first inspect exact files and dependencies, then create a new auth-independent implementation in the clean branch.
- No Supabase project, Production database, customer data, wallet records, payment rail, or live worker was modified by this source-test work.


## ৩০ নভেম্বর ২০২৬ — Legacy source audit সম্পন্ন

- বিস্তারিত audit: `LEGACY_MODULE_SOURCE_AUDIT_20261130_BN.md`.
- Customer Quote candidate branch/commit inspected: `feature/customer-quote-workflow` / `a31884bd3d2dfbfc181cd86631fbd7a924d87053`.
- Auto Work candidate branch/commit inspected: `feature/customer-services-mvp` / `e8c6be117809dd8f94578d8d87f5a3b031ec9eb1`.
- গুরুত্বপূর্ণ finding: দুই legacy module-ই `public.app_user_roles` এবং lowercase `owner/super_admin/admin` authorization-এর ওপর নির্ভরশীল। Customer Quote Admin UI-ও legacy `get_my_admin_access()` ব্যবহার করে। তাই কোনো migration/UI সরাসরি কপি করা নিরাপদ নয়।
- Port strategy: business rules, queue/concurrency, immutable event history, quote/order/payment separation, provider approval এবং budget controls পুনর্ব্যবহারযোগ্য; কিন্তু schema, RPC, RLS, Admin UI authorization নতুন `public.user_roles` এবং uppercase `OWNER/ADMIN/MEMBER` contract অনুযায়ী নতুন করে লিখতে হবে।
- No legacy SQL applied; no database changed.
- Next blocker before runtime work: fresh Supabase project connector read permission + isolated disposable/staging validation capability. GitHub static source gate is PASS, but fresh Auth live tests remain unverified.
