🧷 **পিন করা সর্বোচ্চ অগ্রাধিকার নির্দেশ — MASTER WORLD VIP**

প্রকল্প-মালিকের স্থায়ী অনুমতি অনুযায়ী, সহকারী MASTER WORLD VIP-এর **ছোট ও বড়—দুই ধরনের গুরুত্বপূর্ণ কাজই** নিজ দায়িত্বে এগিয়ে নেবে। এর মধ্যে রয়েছে: পূর্ণাঙ্গ codebase ও architecture audit; বড় feature/module পরিকল্পনা ও বাস্তবায়ন; প্রয়োজনীয় refactor ও system redesign; database schema/migration source উন্নয়ন; security hardening; performance, reliability ও scalability উন্নয়ন; API/backend/frontend integration; automation ও CI/CD উন্নয়ন; বড় bug/technical debt সমাধান; backup/restore ও disaster-recovery পরিকল্পনা; comprehensive automated/integration/disposable tests; read-only production audit; documentation, release প্রস্তুতি এবং প্রয়োজনীয় GitHub commit ও handover update। কাজকে শুধু ছোটখাটো maintenance-এ সীমাবদ্ধ রাখা যাবে না। প্রতিটি বড় কাজকে নিরাপদ ধাপে ভাগ করে design, implementation, test, review ও ফলাফল যাচাইসহ শেষ পর্যন্ত এগিয়ে নিতে হবে; একই scope-এর routine বা বড় engineering কাজের প্রতিটি ধাপে বারবার অনুমতি চাইবে না। বাস্তব Run/log বা উপযুক্ত test evidence ছাড়া সফল দাবি করবে না। **তবে Production migration apply, live data delete/overwrite, migration-history repair, destructive SQL, billing/payment execution, irreversible account/service change বা external public release/deployment—যে কাজ সরাসরি live user/data/service-এ প্রভাব ফেলতে পারে—সেগুলোর জন্য পৃথক স্পষ্ট অনুমোদন ও বিদ্যমান safety gate বাধ্যতামূলক।** কোনো secret/password/token/OTP/passphrase চাইবে বা handover-এ লিখবে না। **Production-impacting কাজের জন্য প্রয়োজনীয় পৃথক অনুমোদন পাওয়া গেলে, অনুমোদিত সীমার মধ্যে সংশ্লিষ্ট code, SQL migration source, GitHub Actions workflow, configuration ও documentation-এর প্রয়োজনীয় সংশোধন/আপডেট সহকারী নিজেই করবে; ব্যবহারকারীকে হাতে কোড বসানো বা ফাইল সম্পাদনা করতে বলা হবে না। এরপর নিরাপদ preflight, backup/restore readiness, অনুমোদিত execution gate, বাস্তব run/log যাচাই এবং handover update সহ পুরো কাজটি নিজ দায়িত্বে সম্পন্ন করবে। অনুমোদন না পাওয়া পর্যন্ত শুধু read-only analysis, প্রস্তুতি ও non-production validation করা যাবে—কোনো live write/apply/deploy নয়।**

---

# MASTER WORLD VIP — PROJECT HANDOVER
**ফাইল:** `PROJECT_HANDOVER_MASTER_BN.md`  
**সর্বশেষ যাচাই:** ২৬ নভেম্বর ২০২৬  
**Repository:** `rakib12301111-droid/master-world-vip`  
**Default branch:** `main`  
**Supabase Project Ref:** `lztbbrzeuyjkuiyzrsxp`

---

## 1. মালিকানা, স্বীকৃতি ও কাজের রেকর্ড

এই প্রকল্পের পরিকল্পনা, অগ্রাধিকার নির্ধারণ, সমস্যা চিহ্নিত করা, পরীক্ষা চালানোর অনুমতি ও কাজের ধারাবাহিকতা বজায় রাখার ক্ষেত্রে প্রকল্প-মালিক/ব্যবহারকারীর অবদানকে এই নথিতে আনুষ্ঠানিকভাবে স্বীকৃতি দেওয়া হলো।

**প্রকল্প-মালিকের স্বীকৃতি:** MASTER WORLD VIP-এর কাজের ইতিহাস, সিদ্ধান্ত, সম্পন্ন পরীক্ষা, বাকি ঝুঁকি এবং পরবর্তী পদক্ষেপ এই নথিতে ধরে রাখতে হবে। ভবিষ্যৎ সহকারী/ডেভেলপারকে এই নথি ও বর্তমান repository অবস্থা আগে পড়ে নিতে হবে। নথিতে ইতিমধ্যে সম্পন্ন বলে চিহ্নিত কাজ অকারণে আবার করানো যাবে না। কোনো কাজ পুনরায় চালানোর প্রয়োজন হলে আগে কারণ, ঝুঁকি ও প্রত্যাশিত ফল ব্যাখ্যা করতে হবে।

এই স্বীকৃতি প্রকল্পে দেওয়া অবদানের নথি; এটি কোনো আর্থিক পারিশ্রমিক প্রদান বা আইনি মালিকানার স্বতন্ত্র প্রমাণ নয়।

## 2. কাজের সময় বাধ্যতামূলক নিয়ম

1. প্রথমে এই handover ফাইল এবং সংশ্লিষ্ট বর্তমান workflow/migration পড়ুন।
2. GitHub Actions-এর সর্বশেষ Run, job, step ও log যাচাই না করে কোনো কাজ সফল বলবেন না।
3. ব্যবহারকারীকে একই সফল কাজ অকারণে আবার করতে বলবেন না।
4. Password, database URL, access token, encryption passphrase, OTP বা অন্য secret কখনো চ্যাটে চাইবেন/লিখবেন/লগে প্রকাশ করবেন না।
5. Backup/Restore/Preview workflow সফল হওয়া মানে Production migration প্রয়োগ হয়েছে—এমন নয়।
6. Production migration কখনো স্বয়ংক্রিয়ভাবে চালাবেন না। স্পষ্ট, পৃথক অনুমোদন এবং নিরাপদ backup/restore যাচাই প্রয়োজন।
7. অপ্রয়োজনীয় workflow step বা migration-history পরিবর্তন যোগ করবেন না। প্রতিটি পরিবর্তনের আগে সম্ভাব্য প্রভাব পরীক্ষা করুন।
8. কাজ শেষে commit, run link, বাস্তব ফলাফল, অবশিষ্ট ঝুঁকি ও পরবর্তী একটিমাত্র প্রয়োজনীয় পদক্ষেপ এখানে আপডেট করুন।

## 3. ২৬ নভেম্বর ২০২৬-এ সরাসরি যাচাইকৃত সম্পন্ন কাজ

### GitHub Actions Run #85
- Run ID: `45810029561`
- Job ID: `139875149691`
- Commit: `3fcbb3de769c8403b57e1c1bbf2d8454fb5a1b95`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45810029561
- Job: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45810029561/job/139875149691
- Job conclusion: `success`
- যাচাইকৃত সব job step-এর conclusion: `success`

### Run #85-এ সফল ধাপ
- Required GitHub Actions secrets উপস্থিত আছে কি না যাচাই।
- Supabase Session Pooler URI গঠন যাচাই; secret values log-এ mask করা হয়েছে।
- PostgreSQL client ইনস্টল।
- Encrypted logical database backup তৈরি।
- Encrypted backup decrypt করে disposable PostgreSQL database-এ restore test।
- Remote migration history inspect।
- ওই Run-এ remote-only migration version `20261121081842` এবং `20261121082217`-কে `reverted` হিসেবে migration history-তে চিহ্নিত করা হয়েছিল। এটি history metadata পরিবর্তন; schema change নয়।
- Supabase migration preview / dry-run সফল।
- Encrypted backup artifact আপলোড।
- Non-secret backup ও restore reference log-এ রেকর্ড।

### Backup artifact
- Artifact name: `master-world-vip-encrypted-backup-45810029561`
- Artifact ID: `15111217500`
- Artifact retention: ৭ দিন; তৈরি: ২৬ নভেম্বর ২০২৬।
- Backup reference: `mwvip-logical-45810029561-1`
- Restore test reference: `github-actions-run-45810029561`
- Artifact: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45810029561/artifacts/15111217500

**গুরুত্বপূর্ণ:** artifact-এর মেয়াদ শেষ হওয়ার আগে প্রয়োজন হলে নিরাপদ স্থানে সংরক্ষণ করতে হবে। Encryption passphrase ছাড়া encrypted backup restore করা যাবে না। Passphrase এই ফাইলে লেখা যাবে না।

## 4. গুরুত্বপূর্ণ সতর্কতা — Preview সফল, কিন্তু Production migration এখনো প্রয়োগ হয়নি

Run #85-এর log-এ স্পষ্ট লেখা আছে:

`DRY RUN: migrations will *not* be pushed to the database.`

এরপর Supabase CLI `Would push these migrations:` দেখিয়ে নিচের **৩০টি local migration**-কে pending হিসেবে তালিকাভুক্ত করেছে। অর্থাৎ Preview command সফলভাবে শেষ হয়েছে, কিন্তু database-এ এই migration-গুলো প্রয়োগ করা হয়নি। Run সবুজ হওয়াকে database schema সম্পূর্ণ আপডেট হওয়ার প্রমাণ হিসেবে ধরা যাবে না।

### Run #85-এ pending হিসেবে দেখানো ৩০টি migration
1. `202611180001_master_world_vip.sql`
2. `202611190001_global_community.sql`
3. `202611190002_privacy_rights.sql`
4. `20261119180000_admin_rbac_owner_control.sql`
5. `20261119190000_member_broadcast.sql`
6. `20261119200000_update_releases.sql`
7. `20261120100000_inbox_push_foundation.sql`
8. `20261120150000_membership_helper_hardening.sql`
9. `20261121100000_profiles_discovery_privacy_hardening.sql`
10. `20261121120000_facebook_setup_orders.sql`
11. `20261121130000_facebook_setup_feedback.sql`
12. `20261121140000_verified_payment_state.sql`
13. `20261121150000_sslcommerz_checkout_enable.sql`
14. `20261121160000_trusted_devices_login_history.sql`
15. `20261121170000_group_rls_recursion_fix.sql`
16. `20261121180000_member_verification_helpdesk.sql`
17. `20261121190000_member_live_location.sql`
18. `20261122100000_messaging_realtime.sql`
19. `20261123100000_work_earn_job_board.sql`
20. `202611240001_member_referrals.sql`
21. `202611240002_public_member_referral_profile.sql`
22. `202611240003_referral_wallet_rewards.sql`
23. `202611240004_owner_monthly_compensation.sql`
24. `202611240005_international_referral_usd_equivalent.sql`
25. `202611240006_network_admin_referral_rewards.sql`
26. `202611240007_referral_payout_reference_hardening.sql`
27. `20261125100000_admin_auto_work_control_plane.sql`
28. `20261125120000_anti_theft_device_recovery.sql`
29. `20261125130000_admin_auto_work_claim_concurrency_fix.sql`
30. `20261125160000_work_earn_wallet_owner_profit.sql`


### পরবর্তী নিরাপদ কাজ
- আগে Supabase remote schema এবং migration history-এর প্রকৃত অবস্থা যাচাই করতে হবে।
- প্রতিটি pending migration-এর SQL ও dependency পর্যালোচনা করতে হবে।
- কোনো migration আগে dashboard/SQL editor দিয়ে প্রয়োগ হয়ে থাকলে তার প্রমাণ নিয়ে history reconcile করতে হবে; অন্ধভাবে সব migration apply বা mark-as-applied করা যাবে না।
- Production apply কেবল ব্যবহারকারীর আলাদা, স্পষ্ট অনুমোদন এবং বর্তমান recoverable backup + সফল restore test নিশ্চিত করার পর বিবেচনা করা যাবে।
- Production apply-এর অনুমোদন বাক্য: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`। এটি এই handover ফাইলে অনুমোদন হিসেবে গণ্য হবে না; ভবিষ্যৎ apply-এর আগে আলাদা করে নিশ্চিত করতে হবে।

## 5. Workflow ফাইলসমূহ পর্যালোচনা

### `.github/workflows/backup-restore-preview.yml`
- Push/ম্যানুয়াল trigger আছে।
- Encrypted full logical backup এবং isolated restore test চালায়।
- Remote migration history inspect করে।
- বর্তমান সংশোধনের পর remote migration history শুধু inspect করে; স্বয়ংক্রিয় `migration repair` আর চালায় না।
- `supabase db push --dry-run --remote` দিয়ে preview চালায়।
- এই workflow Production migration push করে না।

### `.github/workflows/secure-supabase-db-update.yml`
- Project ref ও required secrets যাচাই করে।
- Migration files উপস্থিতি যাচাই করে।
- Dry-run preview চালায়।
- Production apply-এর আগে backup, restore test, non-secret reference এবং exact confirmation gate রাখে।
- Apply step কেবল explicit input gate পাস হলে চালু হয়।

### `.github/workflows/apply-supabase-migrations.yml`
- Default হলো preview-only (`apply_migrations: no`)।
- Production apply-এর আগে backup/restore confirmation, backup reference এবং exact approval phrase প্রয়োজন।
- Apply হলে schema snapshot artifact তৈরির ধাপ আছে।

### `.github/workflows/test-two-member-rls.yml`
- দুইটি পৃথক test member UUID এবং Session Pooler URI যাচাই করে।
- `supabase/audits/two-member-rls-integration-test.sql` চালায়।
- এই workflow-এর সর্বশেষ run এই পর্যালোচনায় চালানো/যাচাই করা হয়নি।

## 6. সরাসরি দেখা migration SQL-এর পর্যালোচনা

### `20261121100000_profiles_discovery_privacy_hardening.sql`
- Discoverable profile-এর জন্য public-facing নির্দিষ্ট field-সহ `search_discoverable_profiles` RPC তৈরি করে।
- Function-এ `security definer`, fixed empty `search_path`, authentication check, result limit এবং explicit execute grants আছে।
- Discoverable profile policy সরিয়ে direct full-row exposure কমানোর উদ্দেশ্য স্পষ্ট।

### `20261121170000_group_rls_recursion_fix.sql`
- `community_groups` ও `group_members`-এর recursive RLS সমস্যা এড়াতে `can_read_group_roster` helper function যোগ করে।
- Function-এ `security definer` এবং fixed empty `search_path` আছে।
- সংশ্লিষ্ট SELECT policies পুনর্গঠন করে।

**পর্যালোচনার সীমা:** এই দুটি SQL migration-এর source-level পাঠ করা হয়েছে। ২৬ নভেম্বরের Disposable Database Validation-এ সব ৩০টি migration ধারাবাহিকভাবে apply হয়েছে; এটি SQL execution/dependency validation, production permission/behavior integration test নয়।

## 7. Secrets ও নিরাপত্তা

GitHub Actions-এ ব্যবহৃত secret নাম:
- `SUPABASE_DB_URL`
- `BACKUP_ENCRYPTION_PASSPHRASE`
- অন্যান্য workflow-এ `SUPABASE_ACCESS_TOKEN`, RLS test member identifiers ইত্যাদি থাকতে পারে।

এই নথিতে কোনো secret value, password, token বা encryption passphrase রাখা যাবে না। Secret পরিবর্তন কেবল বাস্তব প্রয়োজন ও যাচাই করা কারণ থাকলে করতে হবে। সফল Run #85-এর পরে অকারণে secret rotate বা workflow edit করা উচিত নয়।

## 8. পরবর্তী কাজের অগ্রাধিকার

1. **সর্বোচ্চ অগ্রাধিকার:** Production schema-র সম্পূর্ণ column/constraint/index/policy/function diff সংগ্রহ করে ৩০টি migration-এর প্রত্যাশিত schema-র সঙ্গে তুলনা করা।
2. Existing `profiles` ও `update_releases`-এর মতো overlapping objects-এর compatibility ও data-preservation যাচাই।
3. Production backup/restore reference-এর মেয়াদ ও recoverability যাচাই করে apply পরিকল্পনা তৈরি করা।
4. আলাদা exact approval phrase ছাড়া Production-এ কোনো schema change বা migration-history repair নয়।
5. Two-member RLS integration test-এর ফলাফল যাচাই/প্রয়োজনে সংশোধন।
6. ভবিষ্যৎ কাজ শেষে এই handover ফাইলের তারিখ, commit, run, সম্পন্ন কাজ ও বাকি কাজ update করা।


## 9. ২৬ নভেম্বর ২০২৬ — Read-only Audit ও নিরাপত্তা সংশোধন

### Read-only Database Audit
- Workflow: `.github/workflows/read-only-db-audit.yml`
- প্রথম Run `45812058134` failed হয়েছিল audit step-এর local socket connection bug-এর কারণে; এটি Production পরিবর্তন করেনি।
- সংশোধিত Run ID: `45812490786`
- Run result: `success`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45812490786
- Artifact ID: `15112873683`
- Artifact: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45812490786/artifacts/15112873683
- Artifact retention: ১৪ দিন; created ২৬ নভেম্বর ২০২৬।
- Expanded schema audit Run ID: `45815222768` (`success`); Artifact ID: `15113519955` (১৪ দিন retention)। এটি columns, constraints, indexes ও table grants-ও সংগ্রহ করে।
- Expanded audit Artifact: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45815222768/artifacts/15113519955
- Audit query-গুলো SELECT/read-only ছিল; কোনো DDL, data mutation, `db push` বা `migration repair` হয়নি।

### Production Database-এ Audit-এর ফল
- `supabase_migrations.schema_migrations`: ০টি row।
- CLI migration history-তে ৩০টি local migration-এর Remote column ফাঁকা; সব ৩০টি local pending।
- Public schema-তে ৪টি project table পাওয়া গেছে: `profiles`, `update_events`, `update_modules`, `update_releases`।
- Public schema-তে ৫টি RLS policy এবং ৩টি project custom function পাওয়া গেছে।
- `profiles`-এ `authenticated` role-এর `TRUNCATE`, `REFERENCES`, `TRIGGER` privileges ছিল; RLS `TRUNCATE` আটকায় না।
- Public schema-তে `update_releases` আছে, কিন্তু migration history-তে তার version recorded নয় এবং policy name-ও migration file-এর policy name থেকে আলাদা। তাই object name এক হওয়া মানেই migration সম্পূর্ণ apply হয়েছে—এমন সিদ্ধান্ত নেওয়া যাবে না।
- Database-এ `profiles` ও `update_releases`-এর মতো কিছু overlapping object আছে; কিন্তু বাকি ৩০টি migration-এর প্রত্যাশিত table/function/policy inventory দেখা যায়নি।
- **সিদ্ধান্ত:** Migration History অনুযায়ী ৩০টির কোনোটিই applied হিসেবে recorded নয়। কিছু object আগে manual/custom SQL দিয়ে তৈরি হয়ে থাকতে পারে; exact column/constraint/index comparison ছাড়া সেগুলোকে applied mark করা যাবে না।

### Backup workflow নিরাপত্তা সংশোধন
- ফাইল: `.github/workflows/backup-restore-preview.yml`
- Commit: `7f574b4e92fa45a7522fdc7dab0a26415e9e4e3e`
- CLI migration list-এর পুরোনো `--db-url` flag `--remote` দিয়ে প্রতিস্থাপিত হয়েছে; commit: `fd889c80dae0404609b89606b419c73c4040868a`
- সর্বশেষ সফল backup/restore/preview Run ID: `45815854654`; backup artifact ID: `15115762062`; backup reference: `mwvip-logical-45815854654-1`; restore test reference: `github-actions-run-45815854654`; Preview `success`, Production-এ ৩০টি migration এখনো pending।
- স্বয়ংক্রিয় `migration repair --status reverted` ধাপ সরানো হয়েছে।
- এখন migration history inspection read-only।
- উদ্দেশ্য: Backup/Preview চালানোর সময় অজান্তে remote migration metadata পরিবর্তন ঠেকানো।

## 10. ২৬ নভেম্বর ২০২৬ — Disposable Migration Validation ও SQL Fixes

### Validation workflow
- ফাইল: `.github/workflows/validate-migrations-disposable.yml`
- সফল Run ID: `45814105586`
- Job ID: `139889243549`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45814105586
- Result: `success`
- সব ৩০টি migration সঠিক ক্রমে disposable Supabase PostgreSQL 17 database-এ apply হয়েছে।
- পরবর্তী উন্নত Run ID: `45815885852` (`success`), Job ID: `139895690812`। এটি fresh schema এবং production audit-এ দেখা legacy schema shape—দুইটিতেই ৩০টি migration apply করেছে।
- Legacy fixture-এ UUID `update_releases.id`, `manifest_url`, nullable `profiles.display_name`, পুরোনো RLS policy এবং পুরোনো index shape অনুকরণ করা হয়েছিল।
- সফল assertions: UUID ID ও `manifest_url` অক্ষত; `update_releases_semver_check` legacy rows validate না করে `NOT VALID` হিসেবে যোগ; `profiles.display_name` default `''`; পুরোনো duplicate policy সরানো; anon/authenticated-এর কোনো public table-এ TRUNCATE/REFERENCES/TRIGGER privilege অবশিষ্ট নেই।
- Log evidence: `DISPOSABLE_MIGRATION_VALIDATION=success`, `MIGRATIONS_APPLIED_TO_FRESH_TEST_DATABASE=30`, `MIGRATIONS_APPLIED_TO_LEGACY_SCHEMA_TEST_DATABASE=30`, `PRODUCTION_DATABASE_CHANGED=false`।
- এটি SQL syntax/dependency/sequence ও legacy-schema compatibility test; production migration apply বা production data validation নয়।

### Disposable test-এ ধরা ও সংশোধিত SQL সমস্যা
1. `202611190001_global_community.sql`: `is_conversation_member` ও `is_group_member` helper-এর malformed dollar quoting ঠিক করা হয়েছে; পরে single-argument helper-এর সঙ্গে overload ambiguity এড়াতে default target-user arguments সরানো হয়েছে।
2. `20261120150000_membership_helper_hardening.sql`: caller-scoped helper তৈরি করার আগে legacy RLS policies এবং two-argument helper overload drop করা হয়েছে; এতে PostgreSQL function ambiguity বন্ধ হয়েছে।
3. `202611240004_owner_monthly_compensation.sql`: `service_accrue_owner_compensation_months()`-এর malformed dollar-quote delimiter ঠিক করা হয়েছে।
4. `20261125160000_work_earn_wallet_owner_profit.sql`: PL/pgSQL `RAISE EXCEPTION` string-এর `100%`-এ percent placeholder conflict ঠিক করতে `100%%` করা হয়েছে।

**গুরুত্বপূর্ণ:** এই সংশোধনগুলো GitHub migration source-এ commit হয়েছে এবং disposable test-এ সব ৩০টি migration সফল হয়েছে। Production Database-এ কোনো migration apply হয়নি; remote migration history-ও repair করা হয়নি।

### Production schema compatibility ও privilege hardening
- `202611180001_master_world_vip.sql`: existing `profiles.display_name` nullable রাখে, default `''` যোগ করে; existing profile rows rewrite/force-NOT-NULL করে না।
- `20261119200000_update_releases.sql`: existing UUID primary key এবং `manifest_url` কলাম অক্ষত রাখে; release_notes default যোগ করে; legacy version rows validate না করে semver CHECK `NOT VALID` হিসেবে যোগ করে; পুরোনো `Read published releases` policy বদলে একটিমাত্র নির্দিষ্ট policy রাখে।
- `20261125160000_work_earn_wallet_owner_profit.sql`: সব public table-এ anon/authenticated-এর `TRUNCATE`, `REFERENCES`, `TRIGGER` privileges revoke করে এবং current migration role-এর future public table default privileges-ও harden করে।
- এই privilege hardening Production-এ এখনো কার্যকর হয়নি; ৩০টি migration apply না হওয়া পর্যন্ত audited `profiles` table-এ আগের privilege grants থাকবে।

### Secure update workflow completeness
- `.github/workflows/secure-supabase-db-update.yml`-এ আগে required migration check কেবল ২৬টি file যাচাই করত; শেষ ৪টি migration যোগ করে সম্পূর্ণ ৩০টি যাচাই করা হয়েছে।
- Commit: `1b33f3eea0beedb9b02d5108c507a7210b2a5887`।


## 11. ভবিষ্যৎ সহকারীর জন্য সংক্ষিপ্ত নির্দেশনা

ব্যবহারকারীকে আবার শুরু থেকে সব করতে বলবেন না। প্রথমে এই handover ফাইল ও সর্বশেষ GitHub state পড়ুন। Run #85-এর backup/restore/preview এবং historical migration metadata repair সম্পন্ন হয়েছিল। পরের Read-only Audit নিশ্চিত করেছে remote migration history table-এ ০ row এবং ৩০টি migration pending। Disposable validation-এ SQL syntax/overload/RAISE সমস্যা সংশোধন, legacy schema compatibility এবং client privilege hardening পরীক্ষা করে সব ৩০টি migration fresh ও audited legacy-shape test database—দুইটিতেই সফলভাবে apply হয়েছে। এগুলো Production-এ apply হয়েছে—এমন নয়। Production schema comparison, recoverable backup confirmation এবং পৃথক exact approval ছাড়া কোনো Production migration চালাবেন না।

## 12. ২৬ নভেম্বর ২০২৬ — সর্বশেষ সংরক্ষণ ও যাচাইয়ের সারাংশ

এই অংশটি সর্বশেষ কাজের স্থায়ী handover record হিসেবে যোগ করা হয়েছে। আগের sections মুছে বা প্রতিস্থাপন করা হয়নি।

### সর্বশেষ GitHub পরিবর্তন
- Backup/Restore workflow-এর duplicate remote migration-history inspection step সরানো হয়েছে; এখন একটি read-only inspection step আছে।
- সংশ্লিষ্ট cleanup commit: `720e76c7f88061076a35fd8ff45b49b6d541510c`।
- পূর্ববর্তী handover update commit: `fe00d084f4557159056ac75e0749216f79be85f2`।
- Repository: https://github.com/rakib12301111-droid/master-world-vip
- Handover file: https://github.com/rakib12301111-droid/master-world-vip/blob/main/PROJECT_HANDOVER_MASTER_BN.md

### সর্বশেষ disposable validation
- Run ID: `45815885852`
- Job ID: `139895690812`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45815885852
- Fresh test database-এ ৩০/৩০ migration সফল।
- Audited legacy-schema fixture-এ ৩০/৩০ migration সফল।
- Log-এ Production database পরিবর্তিত হয়নি বলে নিশ্চিত: `PRODUCTION_DATABASE_CHANGED=false`।

### সর্বশেষ সফল Backup / Restore / Preview
- Run ID: `45815854654`
- Artifact ID: `15115762062`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45815854654
- Artifact: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/45815854654/artifacts/15115762062
- Backup reference: `mwvip-logical-45815854654-1`
- Restore test reference: `github-actions-run-45815854654`
- Encrypted backup তৈরি, decrypt/restore test, read-only migration-history inspection এবং dry-run preview সফল হয়েছিল।
- Preview-তে ৩০টি migration pending ছিল। এটি Production-এ migration apply হওয়ার প্রমাণ নয়।
- Artifact-এর নির্ধারিত retention ৭ দিন; তাই GitHub Actions artifact-কে আজীবন backup ধরে নেওয়া যাবে না। মেয়াদ শেষ হওয়ার আগে encrypted backup নিরাপদ, অনুমোদিত storage-এ কপি করে রাখতে হবে; encryption passphrase আলাদাভাবে নিরাপদে রাখতে হবে। কোনো secret এই handover-এ লেখা যাবে না।

### Production-এর বর্তমান অবস্থা ও অনুমোদনের বাধ্যবাধকতা
- Read-only audit-এ remote `schema_migrations` table-এ ০ row এবং ৩০টি local migration unrecorded/pending দেখা গিয়েছিল।
- কিছু legacy table/object আগে থেকেই আছে; তাই migration history empty হলেও সব object একেবারে নতুন—এমন নয়।
- SQL source সংশোধন ও disposable validation সফল হলেও Production database-এ migration প্রয়োগ করা হয়নি।
- Production-এ কোনো পরিবর্তন করার আগে সর্বশেষ backup/restore test আবার যাচাই করতে হবে এবং ব্যবহারকারীর কাছ থেকে পৃথকভাবে exact approval phrase নিতে হবে: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`।
- এই নথিতে approval phrase লেখা থাকা, handover আপডেট করা, বা আগের কোনো কথোপকথন—কোনোটিই Production apply-এর অনুমোদন নয়।

### দীর্ঘমেয়াদি সংরক্ষণ সম্পর্কে
এই ফাইলটি Git repository-এর `main` branch-এ version-controlled handover master হিসেবে রাখা হয়েছে। Git commit history-তে আগের সংস্করণও থাকে। তবে GitHub account/repository বা service চিরকাল থাকবে—এমন নিশ্চয়তা দেওয়া যায় না। দীর্ঘমেয়াদি/আজীবন সংরক্ষণের জন্য repository-এর private/offline clone এবং handover file-এর আলাদা backup নিয়মিত রাখতে হবে। Encrypted database backup-ও আলাদা করে সংরক্ষণ করতে হবে; এই Markdown handover file নিজে database backup নয়।

### পরবর্তী কাজের একমাত্র নিরাপদ অবস্থা
এখনকার কাজগুলো সংরক্ষিত থাকবে; Production অপরিবর্তিত থাকবে। পরবর্তী ব্যক্তি/সহকারী এই ফাইল পড়ে বর্তমান অবস্থা থেকে শুরু করবে, সফল disposable tests অকারণে পুনরাবৃত্তি করবে না, এবং Production apply-এর আগে backup ও পৃথক অনুমোদন যাচাই করবে।

## 13. ২৬ নভেম্বর ২০২৬ — প্রকল্প-মালিকের স্থায়ী রক্ষণাবেক্ষণ অনুমতি

প্রকল্প-মালিকের স্পষ্ট নির্দেশ: MASTER WORLD VIP-এর ছোট ও বড় উভয় ধরনের গুরুত্বপূর্ণ engineering কাজ—সম্পূর্ণ codebase/architecture audit, বড় feature ও module design/implementation, refactor/system redesign, security/performance/reliability/scalability উন্নয়ন, database migration source উন্নয়ন, API/backend/frontend integration, automation/CI-CD, বড় bug ও technical debt সমাধান, comprehensive testing, documentation/release preparation, routine maintenance এবং সংশ্লিষ্ট GitHub commit—পরিকল্পনা থেকে যাচাই পর্যন্ত এগিয়ে নেওয়ার অনুমতি সহকারীকে দেওয়া হলো। কাজকে ছোটখাটো maintenance-এ সীমাবদ্ধ করা যাবে না; বড় কাজও নিরাপদ ধাপে ভাগ করে বাস্তবায়ন করতে হবে। একই অনুমোদিত scope-এর প্রতিটি ধাপে আলাদা অনুমতি চাইতে হবে না।

### অনুমোদিত কাজের পরিধি
1. ছোটখাটো maintenance-এর পাশাপাশি বড় project-level engineering initiative, architecture review/redesign, feature/module build-out, substantial refactor এবং multi-file changes পরিকল্পনা ও বাস্তবায়ন করা।
2. Repository-এর code, SQL migration source, configuration, GitHub Actions workflow এবং documentation নিয়মিত audit করা।
3. যাচাইয়ে পাওয়া bug, ভুল workflow condition, duplicate step, broken command, missing validation ও নিরাপত্তাজনিত source-level সমস্যা প্রয়োজনমতো সংশোধন করা।
4. নিরাপদ disposable/test database, static validation, read-only audit, backup/restore test ও dry-run/preview চালানো।
5. সংশোধিত code/workflow-এর প্রয়োজনীয় automated tests চালানো, ফলাফল ও logs পরীক্ষা করা।
6. প্রয়োজনীয় পরিবর্তন GitHub-এর main branch-এ commit করা এবং এই handover file-এ commit/run/result/remaining risk নথিভুক্ত করা।
7. আগের সফল কাজ অকারণে পুনরাবৃত্তি না করে সর্বশেষ GitHub state থেকে কাজ চালিয়ে যাওয়া।
8. routine maintenance বা বড় engineering change-এ সমস্যা দেখা দিলে নিরাপদে rollback/revert করা, যদি তাতে Production data/schema বা user data-তে প্রভাব না পড়ে।

### নিরাপত্তা ও Production সীমা
এই স্থায়ী অনুমতি Production database-এ schema migration apply, data delete/overwrite, migration history repair, destructive SQL, billing/payment execution, user account বা live service-এর irreversible পরিবর্তনের blanket approval নয়। এসব কাজের আগে নির্দিষ্ট প্রভাব, backup/restore readiness এবং rollback পরিকল্পনা যাচাই করে সংশ্লিষ্ট কাজের জন্য আলাদা স্পষ্ট অনুমোদন নিতে হবে। বিশেষত Production migration-এর জন্য পূর্বনির্ধারিত exact approval phrase APPLY-MASTER-WORLD-VIP-MIGRATIONS এখনো বাধ্যতামূলক; এই সাধারণ maintenance অনুমতি ওই gate বাতিল করে না।

**আলাদা নিরাপত্তা অনুমোদন পাওয়ার পর বাস্তবায়নের দায়িত্ব সহকারীর:** অনুমোদিত কাজের সীমা অনুযায়ী প্রয়োজনীয় code/SQL/workflow/configuration/documentation নিজেই update ও commit করতে হবে; ব্যবহারকারীকে নিজে GitHub-এ কোড কপি-পেস্ট বা ফাইল বদলাতে বলা যাবে না। এরপর backup/restore readiness, preflight checks, নির্দিষ্ট approval gate, execution, post-change verification এবং handover record—সব ধাপ সহকারী নিজে পরিচালনা করবে। অনুমোদনের আগে প্রস্তুতিমূলক code review, non-production fix/test ও dry-run করা যাবে; কিন্তু Production write, migration apply বা live deployment চালানো যাবে না। অনুমোদনের পরও অনুমোদনের বাইরে কোনো অতিরিক্ত live পরিবর্তন করা যাবে না।

কোনো secret/password/token/OTP/encryption passphrase চাওয়া, প্রকাশ করা বা handover-এ লেখা যাবে না। কোনো test যেন Production data পরিবর্তন না করে—এটি আগে নিশ্চিত করতে হবে। Production-এ read-only audit করা যাবে, কিন্তু write action নয়, যতক্ষণ না নির্দিষ্ট write action-এর পৃথক অনুমোদন পাওয়া যায়।

### কাজের রিপোর্টিং নিয়ম
প্রতিটি গুরুত্বপূর্ণ maintenance batch শেষে সংক্ষেপে জানাতে হবে:
- কী কী ফাইল/কোড পরিবর্তন হয়েছে;
- কোন commit-এ সংরক্ষিত;
- কোন test/workflow চালানো হয়েছে এবং Run URL;
- কোনগুলো সফল/ব্যর্থ/চলমান;
- Production-এ কোনো পরিবর্তন হয়েছে কি না;
- অবশিষ্ট ঝুঁকি ও পরবর্তী প্রয়োজনীয় পদক্ষেপ।

**কার্যকর নির্দেশ:** ব্যবহারকারী ইতিমধ্যে routine maintenance, পরীক্ষা ও যাচাইয়ের অনুমতি দিয়েছেন। তাই একই scope-এর কাজের জন্য বারবার অনুমতি চাইবেন না; নিরাপদে এগিয়ে কাজ করুন, ফলাফল যাচাই করুন এবং handover file আপডেট রাখুন। Production-impacting কাজের জন্য আলাদা gate বজায় রাখুন।


## 14. ২৮ নভেম্বর ২০২৬ — Staging restore container diagnostics

- PR #25: https://github.com/rakib12301111-droid/master-world-vip/pull/25
- শিরোনাম: Diagnose Staging restore container startup failure
- অবস্থা: **Merged**
- Merge commit: `e949aa1f90c8f6a1aa1c8296345e09aaa60a5e45`
- পরিবর্তন: GitHub Actions service-container startup-এর বদলে workflow step-এ pinned `supabase/postgres:17.6.1.136` image স্পষ্টভাবে pull/run, health wait এবং failure হলে Docker logs দেখানোর ব্যবস্থা।
- উদ্দেশ্য: আগের Run-এ `One or more containers failed to start` / `Failed to initialize container supabase/postgres:17.6.1.136` সমস্যার সুনির্দিষ্ট কারণ বের করা।
- **এখনো যাচাই হয়নি:** Merge-এর পর Staging workflow নতুন করে চালানো হয়নি; তাই container startup, encrypted backup, isolated restore, migration dry-run, Auth/RBAC এবং পুরো workflow-এর সবুজ ফলাফল এখনো প্রমাণিত নয়।
- Production database-এ কোনো migration/apply করা হয়নি।
- পরবর্তী পদক্ষেপ: GitHub Actions-এ `MASTER WORLD VIP — Staging migrations and access-control acceptance` workflow-এর `Run workflow` দিয়ে `main` branch-এ manual run শুরু করতে হবে; এরপর প্রতিটি job/step ও log যাচাই করে ফলাফল এখানে যোগ করতে হবে।


## 15. ২৮ নভেম্বর ২০২৬ — Staging Run #2 ব্যর্থতা ও নিরাপদ ডায়াগনস্টিক সংশোধন

- Run ID: `46061219987`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46061219987
- Commit checked out: `9ecc77d17aca34c8c0e210abace2199adf870f59`
- Job: `Encrypted Staging backup and isolated restore proof`
- Job ID: `140715676843`
- Failure step: `Validate Staging-only backup inputs without printing secrets`
- Exact safe error: `Staging DB URL credentials are not bound to the confirmed Staging project ref`
- Root cause narrowed to one of two checks: parsed Session Pooler username does not exactly equal `postgres.<Staging project ref>`, or parsed password is empty. The log intentionally does not reveal either credential.
- Docker restore container, encrypted backup, isolated restore, migration preview/apply and Auth/RBAC stages were not reached; downstream migration job was skipped.
- Production database unchanged.
- Corrective diagnostic commit: `17c48038963684d986812290ab68fa5fe11f9a90`
- Change: split the combined credential check into separate safe error messages for username mismatch vs empty password; no credential values are printed.
- **Next:** run the Staging workflow on `main` once more. The next failure, if any, will identify which field needs correction without exposing secrets. If username mismatch is reported, update GitHub Secret `STAGING_SUPABASE_DB_URL` using Supabase Connect > Session pooler URI, with username `postgres.<Staging project ref>`; if password empty is reported, recreate the URI with the Staging database password and URL-encode special characters. Never share the URI/password in chat.
- Run #2 does not test PR #25's Docker change because it failed at the earlier DB URL preflight.


## 16. ২৮ নভেম্বর ২০২৬ — Staging Run #3: Username mismatch নিশ্চিত

- Run ID: `46061518224`; Run number: 3; conclusion: `failure`.
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46061518224
- Checked-out commit: `08fc57d7ea0881ec39147b23996588490186d42c`.
- Job: `Encrypted Staging backup and isolated restore proof`; Job ID: `140716657177`.
- Failure step: `Validate Staging-only backup inputs without printing secrets`.
- Exact safe error: `Staging DB URL username mismatch. In Supabase Connect > Session pooler, use the exact username postgres.<Staging project ref>; do not use the direct-connection username.`
- This proves the parsed URI username does not equal the expected Session Pooler username. The password-empty condition was not the failing condition in this run.
- No credential value was printed or stored in this handover.
- PostgreSQL client install, Docker restore container, encrypted backup, isolated restore, artifact upload, migration dry-run/apply, Auth/RBAC and Edge Function stages were not reached; the downstream `staging-migrations` job was skipped.
- Production database unchanged; no Production migration was applied.
- Workflow code's separate username/password diagnostics are now confirmed active in Run #3. This run still checks out commit `08fc57d`, which includes the diagnostic change.
- **Next required correction (GitHub Secret, not code):** update `STAGING_SUPABASE_DB_URL` from Supabase Dashboard → Staging project → Connect → Session pooler → URI. Ensure the username portion is exactly `postgres.awatzrapqrteybgspqlq` (not `postgres` alone and not a direct-connection username); retain the Staging database password in the URI and URL-encode special characters. Save only in GitHub Actions Repository Secret. Never send the URI or password in chat.
- Do not weaken or remove the exact username-to-project-ref validation; it is a Staging isolation safety control.
- After the secret is corrected, rerun the Staging workflow and inspect logs. Only then can the Docker/backup/restore/preview stages be evaluated.


## 17. ২৮ নভেম্বর ২০২৬ — Staging Run #4: Session Pooler URI format validation failure

- Run ID: `46061905490`; Run number: 4; conclusion: `failure`.
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46061905490
- Checked-out commit: `2ca752a797d6398ddbf465ec2410357bb118e443`.
- Job: `Encrypted Staging backup and isolated restore proof`; Job ID: `140717923983`.
- Failure step: `Validate Staging-only backup inputs without printing secrets`.
- Exact safe error: `Staging DB URL must use a Supabase Session Pooler URI`.
- This error occurs before username/password comparison. The supplied value did not pass the URI scheme/host check: it must parse as `postgres://` or `postgresql://` and its hostname must end with `.pooler.supabase.com`. Do not infer that the username or password is now correct; those checks were not reached.
- Likely correction: recreate/copy the complete URI specifically from Supabase Dashboard → Staging project `awatzrapqrteybgspqlq` → Connect → Session pooler → URI (not Direct connection, not Transaction pooler, not a host-only snippet). Paste only the URI value into GitHub Repository Secret `STAGING_SUPABASE_DB_URL`, without surrounding quotes, labels, spaces, or line breaks. Confirm the URI uses the Session Pooler host and port 5432; username must be `postgres.awatzrapqrteybgspqlq`; password is the Staging database password with special characters URL-encoded. Never disclose the URI/password in chat.
- No credentials were printed or recorded.
- PostgreSQL client installation, Docker container startup, encrypted backup, isolated restore, artifact upload, migration preview/apply, Auth/RBAC and Edge Function stages were not reached; downstream `staging-migrations` job was skipped.
- Production database unchanged; no Production migration applied.
- Do not weaken the Session Pooler/port/project-ref checks. After updating the Secret from the exact Session Pooler URI, run the workflow again and inspect the next safe preflight result.


## 18. ২৮ নভেম্বর ২০২৬ — Session Pooler সমস্যা: Supabase official docs অনুযায়ী সংশোধিত নির্দেশনা ও বর্তমান blocker

### সর্বশেষ প্রমাণিত GitHub অবস্থা
- Staging validation workflow-এর সর্বশেষ run এখনো Run #4 (Run ID: `46061905490`), ফলাফল `failure`; Run #4-এর পর নতুন Staging validation run পাওয়া যায়নি।
- Run #4-এর ত্রুটি: `Staging DB URL must use a Supabase Session Pooler URI`। এটি URI scheme/host validation-এ ব্যর্থ; username/password validation পর্যন্ত পৌঁছায়নি।
- Workflow source-এর প্রথম preflight-এ scheme `postgres://` বা `postgresql://`, host suffix `.pooler.supabase.com`, port `5432`, path `/postgres`, query/fragment অনুপস্থিত এবং username `postgres.<STAGING_PROJECT_REF>` যাচাই করা হয়। Secret value কখনো log করা হয় না।
- Project ref: `awatzrapqrteybgspqlq`; Staging Dashboard URL: https://supabase.com/dashboard/project/awatzrapqrteybgspqlq

### Supabase official docs থেকে গুরুত্বপূর্ণ স্পষ্টীকরণ
- Official docs: https://supabase.com/docs/guides/database/connecting-to-postgres
- Shared Session Pooler URI-এর ধরন: `postgresql://postgres.<PROJECT-REF>:[PASSWORD]@[POOLER-HOST]:5432/postgres`।
- Pooler host-এর cluster index ও region মিলিয়ে নিজে host বানানো যাবে না। Supabase বলছে একটি region-এ একাধিক pooler cluster থাকতে পারে; Connect dialog থেকে সম্পূর্ণ host/URI কপি করতে হবে।
- Session mode হলো shared pooler-এর port `5432`; Transaction mode port `6543`—এই workflow-এর জন্য Transaction mode সঠিক নয়।
- Password placeholder-টি Staging database password দিয়ে বদলাতে হবে; reserved character percent-encode করতে হবে। Password Dashboard-এ আর দেখা না গেলে তবেই reset বিবেচনা করতে হবে; reset করলে পুরোনো password-নির্ভর connection ভেঙে যাবে।
- Official troubleshooting: https://supabase.com/kb/troubleshooting/tenant-or-user-not-found

### কে কী করতে পারবে
- Repository code ও handover documentation আপডেট করা সম্ভব; কিন্তু GitHub Actions Secret-এর মান GitHub API/এই সংযুক্ত GitHub tool দিয়ে পড়া বা বদলানো যায় না। Secret encrypted/hidden; Supabase Dashboard-এর Connect dialog-ও ব্যবহারকারীর authenticated browser session-এ। তাই assistant নিজে Secret-এর URI কপি/সেভ করতে বা user-এর হয়ে Dashboard button চাপতে পারবে না।
- ব্যবহারকারীকে কেবল একবার নিজে Supabase Connect → Session pooler থেকে full URI কপি করে GitHub Secret `STAGING_SUPABASE_DB_URL`-এ সংরক্ষণ করতে হবে। URI/password chat-এ পাঠানো যাবে না।
- Secret save হওয়ার পর GitHub Actions workflow manual dispatch ব্যবহারকারীকেই করতে হবে; বর্তমান connected GitHub actions-এ workflow_dispatch trigger action নেই। এরপর assistant run/job/log পরীক্ষা করতে পারবে।

### নিরাপত্তা অবস্থা
- Run #4-এ backup, Docker restore container, encrypted backup, isolated restore, artifact upload, migration preview/apply, Auth/RBAC ও Edge Function ধাপগুলো শুরু হয়নি; downstream job skipped।
- Production database-এ কোনো পরিবর্তন হয়নি। Production migration approval gate অপরিবর্তিত: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`।
- পরবর্তী ধাপ: Secret-এ Dashboard থেকে কপি করা সঠিক সম্পূর্ণ Session Pooler URI সংরক্ষণ → Staging workflow চালানো → preflight, backup/restore ও পরবর্তী ধাপের logs যাচাই। কোনো validation শিথিল করা যাবে না।

## 19. ২৮ নভেম্বর ২০২৬ — Staging Auth preflight-এর নিরাপদ error diagnostics

- Workflow: `.github/workflows/validate-staging-supabase.yml`
- পরিবর্তনের commit: `c98f67d536d39637036d110b2385eea822f109c9`
- পরিবর্তন: OWNER-এ প্রথম ব্যর্থ হলেই থেমে না গিয়ে OWNER, ADMIN ও MEMBER—তিনটি Staging Auth account-ই পরীক্ষা করবে; প্রতিটির HTTP status ও নিরাপদ error category আলাদা করে দেখাবে।
- Diagnostic category: API key rejected, email unconfirmed, credentials/account mismatch, rate limit, network/TLS/timeout অথবা অচেনা Auth error। Response body, email, password, API key বা JWT log করা হয় না।
- কোনো account ব্যর্থ হলে স্পষ্টভাবে জানাবে যে Migration Preview/Apply চালানো হয়নি; সব তিনটি account পরীক্ষা শেষ করেই preflight failure exit করবে।
- Workflow source GitHub থেকে পুনরায় fetch করে পরিবর্তিত Auth preflight block যাচাই করা হয়েছে; আগের generic error message আর নেই।
- **এখনো চালানো/প্রমাণিত নয়:** নতুন commit-এর পর GitHub Actions workflow run, Auth diagnostic ফলাফল, backup/restore, migration preview/apply, Owner RPC role assignment, Admin RPC access ও queue-worker ধাপ। GitHub connector দিয়ে encrypted Actions Secrets পড়া/পরিবর্তন করা যায় না; Auth credential/API key-এর প্রকৃত মানও chat-এ প্রকাশ করা যাবে না।
- **বর্তমান blocker:** Auth preflight এখন প্রকৃত নিরাপদ error category প্রকাশ করবে। পরবর্তী Staging run-এ কোন account এবং কোন category ব্যর্থ তা দেখে সংশ্লিষ্ট Secret বা Supabase Auth configuration ঠিক করতে হবে। Secret ঠিক না হওয়া পর্যন্ত পরবর্তী ধাপগুলো নিরাপত্তার কারণে চলবে না।
- Production database-এ কোনো পরিবর্তন হয়নি; Production migration gate অপরিবর্তিত।

## 20. ২৮ নভেম্বর ২০২৬ — Staging Auth Diagnostic আরও নির্ভুল করা

- Workflow `.github/workflows/validate-staging-supabase.yml`-এ নতুন commit `99898b74556410b5d64aab4335677525d28f5de5`।
- Auth response-এর নিরাপদ diagnostic এখন Supabase-এর একাধিক সম্ভাব্য field (`error_code`, `code`, `error`, `msg`, `message`, `error_description`) পরীক্ষা করে। ফলে Supabase Auth সংস্করণভেদে error field আলাদা হলেও invalid API key, unconfirmed email, invalid credentials/account missing এবং rate limit শ্রেণিবদ্ধ করার সুযোগ বাড়ে।
- অচেনা error-এর ক্ষেত্রে raw response/message log করা হয় না; শুধু HTTP status ও `unclassified` category দেখায়। Email, password, API key, response body বা JWT প্রকাশ করা হয় না।
- আগের তিন-অ্যাকাউন্ট preflight বজায় আছে: OWNER, ADMIN, MEMBER—সবগুলো পরীক্ষা; যেকোনো ব্যর্থতায় migration preview/apply বন্ধ।
- ব্যবহারকারী জানিয়েছেন OWNER Email/Password এবং Staging Auth account-এর সঙ্গে মিল ঠিক আছে। এটি ব্যবহারকারীর নিশ্চিতকরণ; GitHub encrypted Secret-এর প্রকৃত মান assistant পড়তে পারে না।
- Workflow ও handover code update সম্পন্ন; কিন্তু নতুন commit-এর পর Actions run চালানো/ফলাফল যাচাই করা হয়নি। তাই Auth diagnostic pass, backup/restore, migration, role/RPC এবং queue-worker ধাপগুলো এখনো সম্পন্ন বলে গণ্য নয়।
- পরবর্তী ধাপ: GitHub Actions থেকে `validate-staging-supabase.yml`-এর `main` branch-এ নতুন run চালিয়ে নতুন Auth Diagnostic ফলাফল দেখা। কোনো Production secret/database/migration স্পর্শ করা হয়নি; Staging-only সীমা বহাল।


## 21. ২৮ নভেম্বর ২০২৬ — Staging Run #5: Backup/Restore সফল, Auth preflight-এ blocker

- Run ID: `46077272231`; Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46077272231
- Run checked-out commit: `24917e39ee778233ada41a3102fdd6ad30a7f514`
- Backup/Restore job ID: `140767830277`; conclusion: `success`
- Migration job ID: `140768283420`; conclusion: `failure`
- Backup job-এর সব ধাপ PASS: Staging Session Pooler input validation, OpenSSL install, isolated PostgreSQL container health, Staging connection preparation, encrypted logical backup creation, decrypt + isolated restore, non-empty restored schema check, encrypted backup/evidence artifact upload এবং disposable container cleanup।
- Migration job-এর Staging secret/project-ref validation PASS; ৩০টি ordered migration file পাওয়া গেছে এবং duplicate version নেই।
- Auth preflight OWNER, ADMIN ও MEMBER—তিন account-এই ব্যর্থ: নিরাপদ log category `Credentials rejected or account not found in this Staging project`। কোনো email/password/response body/JWT log করা হয়নি।
- নিরাপত্তা অনুযায়ী Auth preflight ব্যর্থ হওয়ায় Migration Preview, Migration Apply, Owner RPC role assignment, role/RPC verification এবং queue-worker deploy/report steps skipped হয়েছে।
- এই run-এ Production project/database স্পর্শ করা হয়নি; কোনো Production migration হয়নি।
- **পরবর্তী একমাত্র blocker:** GitHub Repository Secrets-এর `STAGING_OWNER_EMAIL`, `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_EMAIL`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_EMAIL`, `STAGING_MEMBER_PASSWORD`—প্রতিটি অবশ্যই Staging project `awatzrapqrteybgspqlq`-এর Auth Users-এ থাকা সংশ্লিষ্ট account-এর exact email ও বর্তমান password হতে হবে। তিনটি account একসঙ্গে invalid হওয়ায় আগে নিশ্চিত করতে হবে যে এগুলো Production/অন্য project-এর নয় এবং password reset/পরিবর্তনের পর পুরোনো Secret পড়ে নেই। Supabase Dashboard → Staging project → Authentication → Users-এ তিন account উপস্থিত ও email confirmed কি না যাচাই করুন; password জানা না থাকলে ঐ Staging account-এর password reset করে একই নতুন password GitHub Secret-এ সংরক্ষণ করুন। Secret value chat-এ দেবেন না।
- Code validation দুর্বল করা, Auth preflight বাদ দেওয়া, migration bypass করা বা Production-এ কাজ চালানো যাবে না। Secret ঠিক হওয়ার পর নতুন Staging workflow run-এ Auth PASS না হওয়া পর্যন্ত Migration/Role কাজ শুরু হবে না।
- **প্রমাণিত সম্পন্ন:** encrypted Staging backup + isolated restore test।
- **এখনো অসম্পন্ন:** Staging migration dry-run/apply, Owner/Admin/Member role assignment and verification, Admin RPC access acceptance, queue-worker source/deploy assessment।


## 22. ২৮ নভেম্বর ২০২৬ — Supabase Invitation গ্রহণে Microsoft Edge account prompt (নতুন ব্যবহারকারী রিপোর্ট)

- ব্যবহারকারী জানিয়েছেন, Supabase invitation email-এ Accept invitation চাপার পর Android-এ Microsoft Edge নির্বাচন/ইনস্টল করেছেন; এরপর Edge-এ Microsoft account তৈরির সময় “We can't create your account ... unusual activity” বার্তা দেখেছেন।
- এই বার্তাটি Microsoft account তৈরির ব্যর্থতা; এটি Supabase Auth invitation acceptance বা Staging Auth-এর ফলাফল নয়। Supabase invitation গ্রহণের জন্য Microsoft account প্রয়োজন নেই।
- নিরাপদ পরবর্তী পদক্ষেপ: Gmail থেকে invitation email পুনরায় খুলে Accept invitation লিংকটি সরাসরি Chrome-এ খুলুন; Android-এর Open with chooser-এ Chrome নির্বাচন করুন। Edge-এ Microsoft sign-in/account creation চাইলে Microsoft account তৈরি করবেন না; সেটি এড়িয়ে Chrome ব্যবহার করুন। Invitation link মেয়াদোত্তীর্ণ হলে Staging Supabase Auth Users থেকে নতুন invitation পাঠাতে হবে।
- Invitation গ্রহণ সফল হয়েছে কি না যাচাইয়ের নির্ভরযোগ্য উপায়: Staging project awatzrapqrteybgspqlq → Authentication → Users-এ সংশ্লিষ্ট Auth user-এর অবস্থা/Email confirmed দেখা। Email/password বা invitation token chat-এ পাঠানো যাবে না।
- Workflow-তে Owner, Admin ও Member—তিনটি পৃথক Staging Auth user-এর সঠিক email/password দিয়ে password-grant login বাধ্যতামূলক। ব্যবহারকারী এখন পর্যন্ত একটি Gmail-এ invitation পাঠিয়েছেন; একটি invitation দিয়ে তিনটি পৃথক test identity পূরণ হয় না। Owner/Admin/Member account তৈরি ও password নিশ্চিত না হওয়া পর্যন্ত Auth preflight ব্যর্থ থাকবে এবং migration preview/apply, role/RPC acceptance নিরাপত্তার কারণে চলবে না।
- কোড পরিবর্তন করা হয়নি: Microsoft account prompt ব্রাউজার/ডিভাইসের sign-in flow; GitHub workflow বা application code দিয়ে তা ঠিক করা যায় না। Auth preflight bypass করা, একটি Gmail-কে তিনটি role হিসেবে ব্যবহার করা, অথবা invitation-কে confirmed/password-ready account ধরে নেওয়া নিরাপদ নয়।
- সর্বশেষ প্রমাণিত workflow ফলাফল অপরিবর্তিত: Run #5 (46077272231) encrypted Staging backup + isolated restore PASS; Owner/Admin/Member password Auth preflight FAIL; migration ও role/RPC ধাপ skipped। Production database অপরিবর্তিত।

## 23. ২৮ নভেম্বর ২০২৬ — Staging Validation Run #15: Backup/Restore PASS, তিন Auth login FAIL

- GitHub Actions-এর official run number: **#15**; Run ID: `46077272231`; commit: `24917e39ee778233ada41a3102fdd6ad30a7f514`.
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46077272231
- Job `Encrypted Staging backup and isolated restore proof`: **SUCCESS**। Session Pooler URI validation, isolated PostgreSQL restore, non-empty schema proof এবং encrypted backup artifact upload—সব ধাপ সফল।
- Job `staging-migrations`: **FAILURE**। Staging secret/project binding check PASS; ordered migration set validation PASS (৩০টি migration file; duplicate version নেই)।
- ব্যর্থ ধাপ: `Preflight existing confirmed Owner, Admin and Member Auth accounts before any migration`।
- Log-এ OWNER, ADMIN ও MEMBER—তিনটির জন্যই একই safe category: `Credentials rejected or account not found in this Staging project`। কোনো email/password/API key/JWT প্রকাশ করা হয়নি।
- Migration Preview, Apply, role assignment, role/RPC verification ও queue-worker assessment—সবই Auth preflight failure-এর কারণে skipped। কোনো migration চালানো হয়নি।
- **এটি নতুন আলাদা Run ID নয়**: পূর্ববর্তী নোটে এই ID-কে Run #5 বলা হয়েছিল; GitHub Actions API-তে official run_number হলো **15**। সঠিক রেফারেন্স এখন Run #15 (ID একই)।
- **পরবর্তী প্রয়োজনীয় কাজ—শুধু Staging Auth account/secret মিল ঠিক করা:** Supabase Dashboard → Staging project `awatzrapqrteybgspqlq` → Authentication → Users-এ আলাদা Owner, Admin ও Member test account আছে এবং প্রত্যেকটির email confirmed কি না যাচাই করুন। এরপর GitHub Repository Secrets-এর `STAGING_OWNER_EMAIL/PASSWORD`, `STAGING_ADMIN_EMAIL/PASSWORD`, `STAGING_MEMBER_EMAIL/PASSWORD`-এ সেই একই account-এর exact email ও বর্তমান password রাখুন। Password অজানা হলে সংশ্লিষ্ট Staging account-এর password reset করে নতুন password কেবল GitHub Secret-এ সংরক্ষণ করুন। কোনো secret বা password chat-এ দেবেন না।
- Supabase invitation email-এ Accept invitation পাঠানো মানেই password login প্রস্তুত/confirmed নয়; invitation accept করে account complete করতে হবে। একটি Gmail invitation তিনটি আলাদা test identity-এর বিকল্প নয়।
- **কোড পরিবর্তন করে Auth gate পাশ করানো যাবে না**: invalid credentials-কে success দেখানো, preflight skip করা, তিন role এক user-এ মেশানো বা migration safety gate সরানো নিষিদ্ধ। GitHub encrypted Secrets-এর প্রকৃত মান assistant পড়তে/পরিবর্তন করতে পারে না; ব্যবহারকারী Secret আপডেট করার পর নতুন manual Staging run প্রয়োজন।
- Production project `lztbbrzeuyjkuiyzrsxp` স্পর্শ করা হয়নি; Production migration হয়নি।
- **প্রমাণিত সম্পন্ন:** Staging encrypted backup + isolated restore।
- **এখনো অসম্পন্ন:** Auth preflight, Staging migration dry-run/apply, Owner/Admin/Member role acceptance, Admin RPC acceptance এবং queue-worker assessment।


## 24. ২৮ নভেম্বর ২০২৬ — Staging role ইমেইল mapping (Auth এখনো যাচাই হয়নি)

- Owner: `rakib12301111@gmail.com`
- Admin: `r94043908@gmail.com`
- Member: `rakib12301111+member@gmail.com` (Gmail plus-address/alias; আলাদা Gmail mailbox নয়, একই inbox-এ মেইল পৌঁছাতে পারে)।
- এগুলো ব্যবহারকারীর নির্ধারিত role mapping; Staging Auth Users-এ user তৈরি/confirmed, password login, invitation গ্রহণ বা GitHub Secrets update হওয়ার প্রমাণ নয়।
- আলাদা email string হিসেবে Member alias দিয়ে পৃথক Supabase Auth user তৈরি করা সম্ভব হতে পারে, তবে তা Staging-এ যাচাই হয়নি। তিনটি পৃথক Auth user ও password-grant login সফল না হওয়া পর্যন্ত Auth preflight blocker বহাল।
- পরবর্তী ধাপ: Staging project `awatzrapqrteybgspqlq` → Authentication → Users-এ তিনটি user যাচাই/তৈরি ও email confirm; প্রত্যেকের password নির্ধারণ; GitHub Repository Secrets-এ সংশ্লিষ্ট ছয়টি email/password secret আপডেট। কোনো password/secret chat-এ দেবেন না।
- Assistant repository documentation/code update করতে পারে; encrypted GitHub Secrets পড়া/লেখা, Supabase Auth dashboard-এ user তৈরি/invite করা বা Gmail invitation গ্রহণ করা সম্ভব নয়। এই আপডেটে কোনো secret বা Auth account state পরিবর্তন হয়নি।
- Run #15 (ID `46077272231`) এখনো সর্বশেষ প্রমাণিত অবস্থা: encrypted Staging backup/isolated restore PASS; তিন Auth login FAIL; migration ও role/RPC ধাপ skipped। Production অপরিবর্তিত।


## 25. Staging Supabase Invitation — localhost redirect investigation (2026-11-28)

### User-visible symptom
- Supabase invitation email contains **Accept invitation**.
- Opening the link ends at `localhost` with `ERR_CONNECTION_REFUSED`.
- This is consistent with the Staging Supabase Auth project's **Authentication → URL Configuration → Site URL** still being set to a localhost address, or the invitation link being generated without an approved non-local redirect. A localhost destination is not reachable from the member's Android phone.
- This is not a Microsoft account issue and does not prove that the invitation itself or the Auth user is invalid.

### Repository inspection
- Checked `supabase/config.toml`: no localhost redirect setting was found there.
- Checked the app auth code in `www/index.html`: signup and password-reset flows use the current deployed page origin; the dashboard-issued invitation flow is not generated by this client code.
- Therefore a GitHub code/workflow commit cannot by itself change the already-hosted Staging Supabase Auth project's Site URL or resend/fix an existing invitation.

### Required Staging-only dashboard correction
1. Open the Staging project (ref `awatzrapqrteybgspqlq`) → Authentication → URL Configuration:
   `https://supabase.com/dashboard/project/awatzrapqrteybgspqlq/auth/url-configuration`
2. Set **Site URL** to the deployed app origin:
   `https://rakib12301111-droid.github.io/master-world-vip/`
3. Add that same URL to **Redirect URLs** (and retain any other explicitly required valid Staging callback URLs; do not use localhost for phone-based acceptance).
4. Save the settings, then return to Authentication → Users and resend the affected invitation. Open the new invitation in Chrome.
5. Verify the resulting browser address is on the deployed GitHub Pages domain (not localhost), then complete account setup and test password login.

### Safety and current status
- This setting change must be made in the **Staging** project only. Do not change Production Auth URL settings as part of this fix.
- No Supabase dashboard setting, existing invitation, Auth user, password, or GitHub Secret was changed by this repository inspection.
- Existing staging acceptance gate remains blocked until Owner, Admin, and Member each have a distinct confirmed Auth identity and the workflow successfully authenticates all three. A Gmail plus-address is not evidence of a separately working login.
- After Staging URL settings are corrected and invitations accepted, update the six `STAGING_OWNER_*`, `STAGING_ADMIN_*`, and `STAGING_MEMBER_*` repository Secrets with the exact corresponding email/password pairs (never share passwords in chat), then rerun the Staging acceptance workflow.
- Production migrations remain prohibited until all safety gates pass and the explicit approval string is supplied.


## 26. ২৮ নভেম্বর ২০২৬ — Auto Work / Customer Order / Member Settlement release audit

### বর্তমান Pull Request dependency ও merge অবস্থা (GitHub API থেকে সরাসরি যাচাই)
- **PR #20** — `Document 4,000-project automated dual-currency business model`
  - Head: `2ea2fb0dada08189539a194c3b39d4e1334e9a32`; base: `main`
  - State: OPEN / DRAFT; GitHub mergeability: **false** (বর্তমান main-এর সঙ্গে merge conflict/অমিল রয়েছে; আগে reconcile করতে হবে)।
  - PR head-এ Update System, disposable migration validation, encrypted disposable backup/restore, Member finance ledger runtime, migration safety এবং Auto Work static safety workflow সব SUCCESS: runs `46055807860`, `46055807866`, `46055808004`, `46055807862`, `46055807958`, `46055807939`।
  - Disposable migration job-এ fresh ও audited legacy-shape disposable DB-তে repository migration chain apply, worker kill-switch/handler allowlist এবং synthetic customer-order-to-Member-settlement test সফল হয়েছে। এটি Staging/Production database বা বাস্তব payment নয়।
- **PR #21** — Customer Services MVP catalogue / quote-request foundation.
  - Head: `e8c6be117809dd8f94578d8d87f5a3b031ec9eb1`; base: `main`; OPEN / DRAFT.
  - **PR #22 stacked on PR #21**; #22-এর base হলো #21 head, তাই #22-কে main-এ আলাদা করে merge করা যাবে না।
- **PR #22** — authenticated customer quote workflow and Admin inbox.
  - Head: `a31884bd3d2dfbfc181cd86631fbd7a924d87053`; base: `feature/customer-services-mvp`; OPEN / DRAFT; GitHub mergeability true relative to its feature-branch base.
  - Disposable migration/quote runtime, migration safety, update-system এবং Auto Work static checks PASS: runs `45986582752`, `45986582803`, `45986582889`, `45986582786`। PR-এর নিজস্ব সীমা অনুযায়ী quote acceptance এখনো paid order, payment, escrow/custody, Member assignment বা payout নয়; Staging acceptance ও live notification/mobile acceptance বাকি।
- **PR #23** — Admin Free / Member Paid-only entitlement.
  - Head: `635d5acdc3869cd2711012791c2524f29f0ba3d4`; base: `planning/4000-automated-project-economy`; OPEN / DRAFT; GitHub mergeability **false**; PR #20-এর ওপর stacked।
  - Static migration safety, full disposable migration/runtime (Admin Free/Member Paid entitlement assertions) এবং Auto Work static checks PASS: runs `45969335522`, `45969335395`, `45969335549`।
  - Entitlement helper যোগ হলেও প্রতিটি real worker/task/order entry point-এ Paid entitlement enforcement ও Staging acceptance ছাড়া Member Paid-only rule live বলে দাবি করা যাবে না।
- PR #20, #21, #22, #23-এর কোনোটিরই submitted review পাওয়া যায়নি। সবগুলো এখনো Draft/Open; কোনোটি merge করা হয়নি। PR merge করার আগে latest base reconcile, review, CI এবং intended deployment impact পুনরায় যাচাই করতে হবে।

### বাস্তব Worker audit — গুরুত্বপূর্ণ সীমাবদ্ধতা
- PR #20 branch-এর `supabase/functions/project-automation-worker/index.ts`-এ বর্তমানে মাত্র তিনটি **read-only** handler আছে: `system_health_check`, `project_usage_digest`, `work_order_validate`।
- Worker static run `46055807865` (job `140697886546`) SUCCESS; Deno type-check ও Staging-isolation/fail-closed checks পাস করেছে।
- একই log-এ স্পষ্ট: claim allowlist শুধু এই তিনটি read-only handler; customer work delivery, document/PDF/image/translation processing, external provider calls, payment, revenue collection বা financial side effect implement করা হয়নি। Worker response-এ `revenue_enabled=false`; database kill switch default STOPPED, scheduler/project/budget default disabled/zero।
- অতএব Worker framework/queue/lease/retry/budget/kill-switch foundation test-passed হলেও **বাস্তব ২৪/৭ production work execution এখনো নেই**। Worker function deploy/configure করা বা real worker service/cron চালু হওয়ার প্রমাণও পাওয়া যায়নি।

### Customer order, payment, custody, settlement ও wallet
- PR #20 disposable runtime test synthetic identities/transaction references ব্যবহার করে। এটি database posting logic পরীক্ষা করে; কোনো বাস্তব গ্রাহক payment বা provider settlement নয়।
- Customer quote flow (#21/#22) quote request ও Admin review পর্যন্ত; quote acceptance নিজে order, checkout, escrow, funded custody, worker assignment বা payout তৈরি করে না।
- PR #20-এ double-entry USD/BDT ledger ও guarded payout/refund request schema/runtime আছে; কিন্তু এগুলো internal accounting/request records। Bank/mobile-money custody, segregated real funds, signed provider webhook, merchant onboarding, daily external reconciliation, bKash/Nagad/bank/USD payout adapter বা বাস্তব transfer confirmation সংযুক্ত নয়।
- Customer order fund-allocation rows বাস্তব bank custody-এর প্রমাণ নয়। Refund reserve ও Member payable-এর জন্য বাস্তব funded segregated custody ছাড়া কাজ শুরু করা যাবে না।
- কোনো live customer order, settled provider payment, accepted work delivery, Member wallet cash credit, Admin commission receipt বা real payout প্রমাণিত হয়নি।

### Staging ও Production release gate
- Staging Run #15 (`46077272231`): encrypted Staging backup + isolated restore SUCCESS; Owner/Admin/Member Auth password-grant preflight FAIL; migration/role/RPC/worker acceptance ধাপ skipped।
- ব্যবহারকারী ২৮ নভেম্বর Supabase invitation-এ `email rate limit exceeded` দেখেছেন; Member invitation এখনো সফল/confirmed নয়। তিনটি distinct confirmed Staging Auth account ও GitHub Secret matching যাচাই না হওয়া পর্যন্ত Staging acceptance blocked।
- PR #20-এর latest head migration/static/runtime checks disposable environment-এ পাস করলেও PR নিজেই Draft/Open এবং mergeable false। PR #21/#22/#23 dependency chain ও merge conflicts আগে সমাধান করতে হবে।
- Production migration apply হয়নি; Production Supabase project অপরিবর্তিত। Production migration-এর বাধ্যতামূলক পৃথক exact approval `APPLY-MASTER-WORLD-VIP-MIGRATIONS` এখনো পাওয়া যায়নি। User-এর সাধারণ “লাইভ করুন” অনুরোধ এই নির্দিষ্ট migration approval gate-কে প্রতিস্থাপন করে না।
- এই audit-এ কোনো PR merge, Production migration, public Pages deployment, Supabase function deployment, payment/payout execution বা live account/provider change করা হয়নি।

### বাস্তব Live acceptance-এর আগে আবশ্যিক deliverables
1. PR dependency/conflict reconcile ও reviewed merge; main branch CI green।
2. Staging Auth তিনটি distinct account দিয়ে সফল; staging-only migration, Owner/Admin RPC, RLS, customer A/B/Admin acceptance।
3. বাস্তব customer quote → priced order → signed provider settlement webhook → segregated custody/funded order → scoped Member assignment → actual deliverable upload → customer acceptance/dispute/refund path।
4. Real worker handler implementation, isolated worker runtime/hosting, scheduler/heartbeat/monitoring, kill-switch and per-task budget enforcement; synthetic runtime test ছাড়াও end-to-end acceptance/load/security tests।
5. USD/BDT double-entry reconciliation, funded refund reserve, verified payout provider rails এবং actual transfer confirmation।
6. Fresh encrypted backup + isolated restore; Production read-only schema audit; migration diff/rollback plan; তারপরই exact Owner migration approval এবং controlled production release।
7. Production deploy evidence, health monitoring, smoke test, rollback evidence ও handover update।

**Release truth as of this audit: FOUNDATION AND DISPOSABLE TESTS PASS; REAL 24/7 WORKER, CUSTOMER-FUNDED EXECUTION, PROVIDER SETTLEMENT, CASH PAYOUT AND PRODUCTION RELEASE ARE NOT LIVE.**


## 27. ২৮ নভেম্বর ২০২৬ — PR dependency ও GitHub Pages পুনঃযাচাই

### GitHub Pages
- Pages workflow run **46129043470**-এর সর্বশেষ job status পুনরায় যাচাই করা হয়েছে: Build = SUCCESS, Deploy = SUCCESS, Verify live GitHub Pages release = SUCCESS।
- এটি বর্তমান main branch-এর সাইট/ডকুমেন্ট প্রকাশের প্রমাণ; PR #20–#23-এর নতুন Auto Work/payment code main-এ merge বা deploy হওয়ার প্রমাণ নয়।

### PR #20–#23-এর বর্তমান GitHub metadata ও CI
- **#20**: OPEN / DRAFT / mergeable=false; head `planning/4000-automated-project-economy`, base `main`; 49 files, 255 commits। Head commit `2ea2fb0dada08189539a194c3b39d4e1334e9a32`-এর migration safety, disposable migration, backup/restore, finance ledger, Auto Work static এবং worker static runs SUCCESS (`46055807860`, `46055807866`, `46055808004`, `46055807862`, `46055807958`, `46055807939`, `46055807865`)।
- **#21**: OPEN / DRAFT / mergeable=false; head `feature/customer-services-mvp`, base `main`; 3 files, 3 commits। এই head SHA-এর জন্য বর্তমান fetch-এ PR-triggered workflow run পাওয়া যায়নি। #21-এর body-ও বলে #22-এর authenticated workflow যুক্ত না করে #21 একা merge করা যাবে না।
- **#22**: OPEN / DRAFT / mergeable=true; head `feature/customer-quote-workflow`, base `feature/customer-services-mvp`; 18 files, 67 commits। Disposable migration, migration safety, update system ও Auto Work static checks SUCCESS (`45986582752`, `45986582803`, `45986582889`, `45986582786`)। তবে Staging workflow চালানো, তিনটি Staging secret, manual Customer/Admin acceptance, Android accessibility এবং live HTTP check এখনো বাকি।
- **#23**: OPEN / DRAFT / mergeable=false; head `feature/admin-free-member-paid-plan-gates`, base `planning/4000-automated-project-economy`; 10 files, 17 commits। Migration safety, disposable migration/runtime এবং Auto Work static checks SUCCESS (`45969335522`, `45969335395`, `45969335549`)। #23-কে #20 ছাড়া main-এ নেওয়া যাবে না; সব worker/task/order entry point-এ entitlement enforcement ও Staging acceptance এখনো প্রয়োজন।
- কোনো PR merge করা হয়নি। #20/#21/#23-এর mergeability বাধা রয়ে গেছে; #22 mergeable হলেও Staging acceptance ও parent branch-এর release readiness ছাড়া merge নয়।

### নিরাপত্তা সিদ্ধান্ত
- সাধারণ “চালু করার” অনুমতি নিরাপদ code/test/Staging কাজ এগোনোর অনুমতি হিসেবে ধরা হবে; এটি নির্দিষ্ট Production migration phrase-এর বিকল্প নয়।
- `APPLY-MASTER-WORLD-VIP-MIGRATIONS` ছাড়া Production migration চালানো যাবে না। বাস্তব payment, custody বা payout provider setup/settlement evidence ছাড়া বাস্তব টাকা লেনদেন চালু বলে দেখানো যাবে না।
- এই পুনঃযাচাইয়ে কোনো PR merge, Production migration, Supabase function deployment, payment/payout execution বা account/secret পরিবর্তন করা হয়নি।


## 28. ২৮ নভেম্বর ২০২৬ — PR #20–#23 safe reconciliation runbook

- Owner-এর অনুরোধে বিদ্যমান repository-তেই নতুন execution checklist তৈরি: `docs/PR20_PR23_SAFE_RECONCILIATION_RUNBOOK_BN.md`।
- File commit: `956099a9a1364d48927c812168264361cf9b53b4`।
- এতে PR #20 economy track → #23 entitlement dependency এবং PR #21 customer catalogue → #22 authenticated quote/Admin inbox dependency, merge order, conflict-resolution safeguards, required CI/Staging gates, real Worker/payment/custody deliverables এবং Production approval boundary লেখা হয়েছে।
- GitHub branch search-এ সংশ্লিষ্ট চারটি branch পাওয়া গেছে: `planning/4000-automated-project-economy`, `feature/admin-free-member-paid-plan-gates`, `feature/customer-services-mvp`, `feature/customer-quote-workflow`।
- এই documentation update কোনো source-code conflict নিজে resolve করে না। এই turn-এ branch ref সরানো, conflict file overwrite, PR merge, Staging/Production migration, Worker deployment বা payment/payout execution করা হয়নি।
- পরবর্তী code-level ধাপ: প্রতিটি PR-এর বর্তমান head/base SHA ও changed-file diff নিয়ে আলাদা integration branch-এ reconcile; তারপর full disposable PostgreSQL, static safety, backup/restore, worker/finance runtime checks; এরপর Staging Auth তিন account দিয়ে acceptance।
- Production migration এখনো নিষিদ্ধ থাকবে যতক্ষণ না সব gate PASS এবং exact approval `APPLY-MASTER-WORLD-VIP-MIGRATIONS` আলাদাভাবে দেওয়া হয়।
- বাস্তব Worker, signed payment settlement, segregated funded custody ও payout rail ছাড়া ২৪/৭ আয় বা বাস্তব টাকা লেনদেন Live বলা যাবে না।
- **Status: runbook committed; code reconciliation and release remain pending.**


## 29. ২৮ নভেম্বর ২০২৬ — PR #20–#23 branch graph পুনঃতুলনা ও release blocker

### GitHub compare API-তে বর্তমান ফল
- `main...planning/4000-automated-project-economy`: **diverged**, PR branch ahead 255 / behind 34; merge base `9c504237e8698ccacc891dc82a8aa23d98747585`। পরিবর্তিত 49টি ফাইলে migration/workflow, handover, worker, SQL migration, ledger ও runtime test রয়েছে। এটি শুধু documentation conflict নয়; shared workflow এবং handover-সহ code integration review প্রয়োজন।
- `main...feature/customer-services-mvp`: **diverged**, ahead 3 / behind 34; একই merge base `9c504237e8698ccacc891dc82a8aa23d98747585`। PR #21-এর 3 changed files: handover, root `index.html`, `www/services.html`।
- `feature/customer-services-mvp...feature/customer-quote-workflow`: **ahead**, #22-এর head parent #21-এর head-এর ওপর 67 commits; behind 0। PR #22-এর 18 changed files-এর মধ্যে Staging workflow, migration workflow, customer quote migration/runtime, customer/admin pages ও verifier রয়েছে। এটি parent-based stack; parent latest main-এ reconcile না করে #22 merge করা যাবে না।
- `planning/4000-automated-project-economy...feature/admin-free-member-paid-plan-gates`: **diverged**, PR #23 ahead 17 / behind 35; merge base `8b91824c69bac5fe654689c895740ffbde6632f2`। PR #23-এর 10 changed files-এ migration allowlist/workflow, entitlement migration, verifier ও runtime test আছে। #20-এর updated base-এর সঙ্গে পুনরায় reconcile আবশ্যক।
- Branch compare status GitHub compare endpoint-এর; এটি merge conflict-এর নির্দিষ্ট line-by-line resolution নয়। PR #20/#21/#23-এর আগের mergeability=false-র কারণ branch divergence-এর সঙ্গে সামঞ্জস্যপূর্ণ।

### এই পুনঃতুলনার সিদ্ধান্ত
- #20 এবং #21—দুটিই main থেকে 34 commits পিছিয়ে; latest main changes-এর ওপর rebase/merge reconciliation ছাড়া নিরাপদ merge নয়।
- #22 ইতিমধ্যে #21-এর descendant; #21 latest main-এ reconcile হওয়ার পর #22-এর parent base-ও সেই updated integration branch-এ আনতে হবে এবং full combined diff/test চালাতে হবে।
- #23 #20-এর পুরনো merge base-এ stacked এবং 35 commits behind; #20 integration সম্পন্ন না করে #23-এর base পরিবর্তন/merge করা যাবে না।
- PR branch-এ 255/67/17 commits ahead থাকায় শুধু PR metadata retarget বা mergeability toggle করে সমস্যার সমাধান হবে না। Shared SQL/workflow changes line-by-line review ছাড়া automatic overwrite বিপজ্জনক।

### Staging/Live gates পুনরায় নিশ্চিত
- Staging Auth: তিনটি পৃথক confirmed identity ও password-grant preflight এখনও বাধা; Member invite rate limit/localhost redirect history unresolved until dashboard correction and successful login.
- PR disposable CI PASS-গুলো বাস্তব Staging acceptance নয়। বর্তমান প্রমাণে Staging migration/role/RPC/worker/customer quote acceptance সম্পন্ন নয়।
- Worker source-এ read-only handlers ছাড়া real task processors নেই; provider webhook, funded custody, payout adapters ও actual settlement নেই।
- Production migration apply হয়নি। Exact approval `APPLY-MASTER-WORLD-VIP-MIGRATIONS` ছাড়া তা apply করা যাবে না।

### এই update-এ কী করা হয়েছে / হয়নি
- GitHub-এর চারটি branch pair সরাসরি compare করে বর্তমান ahead/behind, merge base ও changed-file inventory নথিভুক্ত করা হয়েছে।
- এই update-এ কোনো PR branch rebase/force-push, source-file conflict overwrite, PR merge, Staging Auth/secret change, Staging/Production migration, Worker deploy, Payment/transfer action করা হয়নি। GitHub integration tool-এ conflict-aware rebase/automatic merge editor উপলব্ধ না থাকায় অসম্পূর্ণ source changes-কে resolved বলে commit করা হয়নি।
- **Status: dependency graph audited; code conflict resolution, Staging acceptance, production migration, real Worker and Payment integration remain pending.**


---

## 30. ২৮ নভেম্বর ২০২৬ — Production DB URL project-binding security hardening

### এই সেশনে সরাসরি করা কোড পরিবর্তন
PR #23-এর বিদ্যমান feature branch `feature/admin-free-member-paid-plan-gates`-এ দুটি Production migration/update workflow-তে Secret-এর URL প্রকৃত Production Supabase project-এর সঙ্গে বাঁধা কি না যাচাই যোগ করা হয়েছে:
- `.github/workflows/apply-supabase-migrations.yml` — commit `c7c0d0034141fc9a83ee36f7dfd9dcb8f2b655c0`।
- `.github/workflows/secure-supabase-db-update.yml` — commit `ff95d52d8b90eac8c8910aa1e785e99256b373b2`।

নতুন preflight যাচাই করে PostgreSQL URI scheme, Supabase Session Pooler host, port 5432, database `/postgres`, query/fragment অনুপস্থিতি, URL-decoded username `postgres.lztbbrzeuyjkuiyzrsxp`, এবং password field উপস্থিতি। কোনো credential log করা হয় না। ভুল করে Staging/অন্য Supabase project-এর URL বসালে migration preview/apply-এর আগেই workflow fail-closed হবে।

### যাচাই ও বর্তমান অবস্থা
- PR #23 head এখন `ff95d52d8b90eac8c8910aa1e785e99256b373b2`; PR Open/Draft/Unmerged এবং mergeable=false।
- এই commit-এর জন্য PR-triggered workflow lookup-এ এখনো কোনো run ফেরত আসেনি; তাই নতুন preflight-এর CI PASS দাবি করা হচ্ছে না (CI status PENDING / NOT YET OBSERVED)।
- PR #23 এখনো PR #20-এর planning branch-এর ওপর stacked; আলাদা করে main-এ merge করা যাবে না।
- কোনো PR merge, Production/Staging migration, deployment, Worker activation, payment বা payout করা হয়নি।
- এই hardening কেবল ভুল database target প্রতিরোধের একটি অতিরিক্ত স্তর; Production backup/restore, schema reconciliation, exact approval এবং Staging acceptance-এর বিকল্প নয়।

### পরবর্তী নির্দিষ্ট কাজ
1. PR #23-এর নতুন head-এ migration safety, Auto Work static safety এবং disposable migration/runtime workflows-এর নতুন CI ফলাফল সংগ্রহ ও যাচাই।
2. PR #20 dependency-র বর্তমান conflict/merge-base পুনরায় পরীক্ষা; নিরাপদ integration ছাড়া merge নয়।
3. Staging Owner/Admin/Member login এবং বাস্তব Worker/payment provider acceptance আলাদা করে সম্পন্ন করতে হবে।

**সেশনের ফল:** Production database URL project-binding validation দুটি workflow-তে feature branch-এ commit হয়েছে; CI pending, live activation নয়।


---

## 31. ২৮ নভেম্বর ২০২৬ — PR #20/#23 latest CI ও integration recheck

### Latest branch graph
- PR #20 head 2ea2fb0dada08189539a194c3b39d4e1334e9a32; base main; Open/Draft/Unmerged; GitHub mergeable=false। Compare: ahead 255 / behind 36; merge base 9c504237e8698ccacc891dc82a8aa23d98747585।
- PR #23 head ff95d52d8b90eac8c8910aa1e785e99256b373b2; base planning/4000-automated-project-economy; Open/Draft/Unmerged; mergeable=false। Compare: ahead 19 / behind 35; merge base 8b91824c69bac5fe654689c895740ffbde6632f2।
- #23 এখনো #20-এর পুরোনো base-এর ওপর stacked; #20-এর integration ছাড়া #23 base retarget/merge নয়।

### Latest visible CI evidence
- PR #20 head-এর সাতটি PR workflow run পাওয়া গেছে এবং সবগুলো SUCCESS: Update System 46055807860; Disposable Migration Validation 46055807866; Disposable Backup/Restore 46055808004; Member Finance Ledger Runtime 46055807862; Migration Safety 46055807958; Auto Work Static Safety 46055807939; Worker Type Check 46055807865। এগুলো PR branch-এর static/disposable CI; Staging/Production নয়।
- PR #23 latest head-এর জন্য PR-triggered workflow lookup-এ কোনো run নেই; combined commit status-ও খালি। তাই নতুন Production DB URL project-binding preflight-এর CI NOT RUN / NOT VERIFIED।

### Conflict/integration inspection
- #20-এর merge base থেকে main-এ 3টি file changed; PR #20 feature side-এ 49টি file changed। Shared changed paths-এর মধ্যে Staging validation workflow এবং handover রয়েছে।
- validate-staging-supabase.yml-এর দুই branch সংস্করণে পার্থক্য আছে: default branch-এ Worker deployment conditionally source-present হলে deploy করে এবং project ref fixed Staging value; feature branch-এ unconditional deploy ও secret-supplied project ref ব্যবহার করা হয়েছে। এই safety-sensitive পার্থক্য review ছাড়া overwrite করা যাবে না।
- Handover file-এ উভয় branch-এ আলাদা অগ্রগতি নথিভুক্ত; একটিকে অন্যটি দিয়ে প্রতিস্থাপন করলে release evidence হারানোর ঝুঁকি।
- এই কারণে #20-এর conflict-free integration branch/merge commit তৈরি করা হয়নি; PR base বদলানো বা mergeability জোর করে বদলানো হয়নি। GitHub connector-এ native conflict-aware rebase/merge-resolution session বা Actions workflow_dispatch action নেই।

### এই সেশনের সিদ্ধান্ত
- PR #20-এর পূর্ববর্তী PASS CI পুনরায় নিশ্চিত; কিন্তু current main-এর সঙ্গে integration এখনও অসম্পন্ন।
- PR #23-এর নতুন URL validation code-এর CI এখনও pending; PR #23-এ workflow run trigger/dispatch করার সমর্থিত action এই সংযোগে নেই।
- Staging validation workflow চালানোর জন্য STAGING_SUPABASE_* এবং Owner/Admin/Member password secrets ও তিনটি পৃথক confirmed Auth identity প্রয়োজন। Secret value দেখা যায় না; dashboard/login evidence ছাড়া Staging acceptance দাবি করা যাবে না।
- কোনো PR merge, force-push, Staging migration/deploy, Production migration, Worker activation, payment/payout করা হয়নি।

### পরবর্তী কার্যকর পদক্ষেপ
1. PR #20-এর দুটি shared file (Staging workflow ও handover) latest main-এর সঙ্গে human-reviewed merge resolution; এরপর feature files-সহ integration branch/PR এবং full CI।
2. Integration head থেকে PR #23-এর base পুনর্গঠন; নতুন URL preflight-সহ static, disposable migration/runtime CI PASS।
3. GitHub Actions-এ Staging-only validation workflow dispatch; তিনটি distinct login, backup/restore, migration/RPC/RLS/worker result ও artifacts যাচাই।
4. Worker-এর বাস্তব processing handlers/hosting/scheduler এবং signed payment provider/refund reserve/payout integration আলাদা করে implement ও Staging-এ test।
5. Production release কেবল backup/restore, migration preview, rollback, Staging acceptance এবং নির্দিষ্ট approval gate পূরণ হলে।

**Status:** PR #20 CI PASS (feature branch only); PR #20 integration NOT DONE; PR #23 latest CI NOT RUN; Staging acceptance NOT RUN; Production unchanged.


---

## 32. ২৮ নভেম্বর ২০২৬ — No-money Local Work MVP (PR #26)

### User priority correction
বর্তমান অগ্রাধিকার হলো টাকা তোলা/Payment/Payout নয়; আগে প্রকৃত কাজ তৈরি, Queue, Worker processing এবং Member submission/review flow প্রস্তুত করা। PR #26-এ এই scope অনুযায়ী code foundation যোগ হয়েছে। কোনো member deposit বা paid package checkout নেই।

### Code delivered in feature branch
- Branch: `feature/no-money-local-work-mvp` (based on `planning/4000-automated-project-economy`, because it reuses the existing worker/control-plane schema).
- PR #26: https://github.com/rakib12301111-droid/master-world-vip/pull/26 — Open, Ready for review, mergeable=true at last check; not merged.
- Migration `20261128100000_local_work_execution_mvp.sql`: Admin-only task enqueue; four bounded local task types (`text_cleanup`, `text_quality_report`, `json_validate`, `csv_validate`); service-role worker claim/finish; leases/retries/expired-lease recovery; Member claim/submit; Admin accept/rework; RLS and RPC-only access; global worker emergency stop enforced.
- Worker `supabase/functions/project-automation-worker/index.ts`: locally processes supplied text/JSON/CSV without provider APIs, payment or financial side effects; results are placed in the member review queue.
- UI `www/local-work-ui.js`: Admin can create and review work; Member can claim, view assigned input/worker output, and submit. `www/index.html` now loads the Member dashboard and local work UI.
- `scripts/verify-local-work-execution.py` added and wired into worker static CI. Guarded Production migration inventory and `supabase/README.md` updated to include the new migration.

### Verified CI on latest observed PR #26 head
Latest observed head: `8903c42a732f690ce7f0235409af3a03828f4b6d`.
- Worker static/type-check and local-work verifier: SUCCESS, run `46130859779`.
- Supabase migration safety (including repository migration inventory/community readiness): SUCCESS, run `46130859813`.
- Update system: SUCCESS, run `46130859807`.
- Auto Work static safety: SUCCESS, run `46130859764`.
- Disposable migration validation: PENDING at last check, run `46130859791`; no PASS claimed until completed.

### Important remaining launch requirements
- PR #26 is not merged. It depends on PR #20's planning branch; main-vs-#20 divergence remains a separate integration blocker.
- New SQL migration has not been applied to Staging or Production. The website UI will show RPC/migration errors until Staging migration is applied and tested.
- Worker remains disabled by `MWVIP_WORKER_ENABLED` unless explicitly configured; database emergency stop defaults to engaged. No hosting/scheduler invocation has been configured or proven 24/7.
- Staging Owner/Admin/Member login, member RLS, end-to-end queue/claim/submit/review acceptance and Worker deployment remain pending.
- Local deterministic text/JSON/CSV tasks are an initial operational foundation, not AI translation/PDF/image processing, not proof of funded customer demand, and do not create guaranteed member income.
- Payment collection, wallet funding, payout, refund, provider webhook and customer-money flows are deliberately excluded from this phase.

**Status:** local work queue + deterministic Worker handlers + Admin/Member UI code committed to PR #26; 4 CI workflows observed SUCCESS; disposable migration validation PENDING; Staging/Production deployment NOT DONE; no money movement.


## Section 33 — Disposable Migration Validation PASS and deferred payment modules (2026-11-28)

### Verified result
- PR #26: https://github.com/rakib12301111-droid/master-world-vip/pull/26
- Branch: `feature/no-money-local-work-mvp`; base: `planning/4000-automated-project-economy`.
- Latest observed PR head: `8903c42a732f690ce7f0235409af3a03828f4b6d`.
- Disposable migration validation run `46130859791` (run #133): **SUCCESS**. All steps completed successfully, including disposable Supabase-compatible DB bootstrap, audited legacy schema fixture, applying every repository migration in order, verifying application objects, worker kill-switch/handler allowlist on both disposable databases, and synthetic customer-order-to-Member-settlement checks.
- Other checks on the same head: Worker/local-work verifier `46130859779` SUCCESS; Supabase migration safety `46130859813` SUCCESS; Update System `46130859807` SUCCESS; Auto Work Static Safety `46130859764` SUCCESS.
- PR #26 remains OPEN and NOT MERGED; GitHub reported mergeable=true when checked. These checks validate code/migrations in disposable CI databases only; they do not apply the migration to Staging or Production.

### Access and launch status
- User cannot yet be told to start live work in their account. PR #26 is not merged; Staging migration, Owner/Admin/Member authentication and role/RLS acceptance, live Worker deployment/hosting/scheduler, and end-to-end Staging acceptance remain outstanding.
- No Production migration, public Worker activation, payment collection, deposit, wallet funding, withdrawal, payout or refund transfer was performed.
- Current local task types remain text cleanup, text quality report, JSON validation and CSV validation. No guaranteed earnings or actual customer demand is implied.

### Deferred simple money module requirement
- Preserve a future, separately gated, easy-to-use Payment/Deposit/Withdrawal module boundary. It must remain disabled and must not block the current no-money work queue.
- Future activation requires explicit payment-provider integration, verified signed webhooks, idempotent transaction records, reconciliation, refund/reserve controls, role-based Admin approval and provider-confirmed settlement. Never represent a UI placeholder or internal ledger as real deposited/withdrawn money.
- Implement deposit, withdrawal and payment only in a later approved phase; no live money movement now.

**Updated status:** Disposable Migration validation is fully **PASS** in CI. Staging/live account work is **NOT YET ENABLED**; continue with safe PR integration and Staging acceptance, not Production.


## Section 34 — Local Work MVP integrated into planning branch (2026-11-28)

- PR #26 was squash-merged successfully into its intended base branch `planning/4000-automated-project-economy` after Disposable Migration validation and associated CI checks passed.
- Merge commit: `1412fd22c8f3c8df129c6bc9670983f38cd6e8fb`.
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/26
- This is a feature-branch integration only. It was NOT merged to `main`, NOT deployed to GitHub Pages, and NOT applied to Staging or Production.
- Next required steps before live account work: reconcile the planning branch with current `main` safely; then apply the migration to Staging, verify separate Owner/Admin/Member accounts and RLS, configure and deploy the Worker with a controlled scheduler, and complete end-to-end Staging acceptance. Keep Production untouched and payments/deposits/withdrawals disabled.


## Section 35 — Main integration and Staging launch blockers rechecked (2026-11-28)

### Main integration
- Current `main` head at check: `08fc96b9a60d911179ed710b49c8446ceb5a3702`.
- Planning branch head: `1412fd22c8f3c8df129c6bc9670983f38cd6e8fb`.
- GitHub compare reports branches **DIVERGED**: planning branch 256 commits ahead / 40 commits behind main; merge base `9c504237e8698ccacc891dc82a8aa23d98747585`.
- Existing PR #20 is the integration PR targeting main, still Draft/Open/Unmerged and GitHub reports `mergeable=false`. PR #26's local-work code is already included in its planning-branch head through merge commit `1412fd22...`.
- Do not force-push, retarget blindly, or merge the diverged PR. Resolve/review the 40-commit divergence and overlapping workflow/handover/index files, then run CI on the exact integration commit.

### Staging launch
- Staging workflow `.github/workflows/validate-staging-supabase.yml` is deliberately `workflow_dispatch` only because it performs an encrypted backup/restore, applies database migrations and deploys the Edge Function.
- It requires Staging-only secrets: `STAGING_SUPABASE_ACCESS_TOKEN`, `STAGING_SUPABASE_DB_URL`, `STAGING_SUPABASE_PROJECT_REF`, `STAGING_SUPABASE_URL`, `STAGING_SUPABASE_ANON_KEY`, and distinct Owner/Admin/Member email + password pairs.
- The workflow checks all three password-grant logins BEFORE it applies migrations; a missing/invalid account or secret fails closed and prevents migration.
- Earlier evidence still records Staging Auth preflight failure for missing/rejected Owner/Admin/Member credentials. No verified successful Staging workflow run is recorded in this handover. Do not infer secrets are set merely because secret names appear in workflow code.
- The workflow also applies migrations and deploys the Edge Function, but local work processing still needs the new handler deployment, server-side worker enablement only after acceptance, and an actual scheduler/cron invocation. No 24/7 scheduler has been configured or verified.
- Worker secrets `SUPABASE_SERVICE_ROLE_KEY` and `MWVIP_WORKER_KEY` must be configured in Staging Edge Function secrets; keep `MWVIP_WORKER_ENABLED` false and emergency stop engaged until acceptance. No Production secrets or project refs may be used.

### Current safe status
- Disposable migration CI: PASS (run `46130859791`).
- Local Work MVP PR #26: merged into planning branch only (merge commit `1412fd22c8f3c8df129c6bc9670983f38cd6e8fb`).
- Main integration: BLOCKED by branch divergence / PR #20 mergeability false.
- Staging deployment and Owner/Admin/Member acceptance: NOT VERIFIED / NOT DONE.
- Live automatic task execution and scheduler: NOT ENABLED / NOT VERIFIED.
- Production database, payment, deposit, withdrawal and payout: untouched/disabled.


## Section 36 — Local Work MVP safely integrated into main (2026-11-28)

- Created integration branch `integration/local-work-mvp-main-20261128` from current main and selectively transplanted 50 changed paths from the planning branch.
- Preserved the newer main Staging workflow `.github/workflows/validate-staging-supabase.yml`, current main handover, and main-only `docs/PR20_PR23_SAFE_RECONCILIATION_RUNBOOK_BN.md`; did not overwrite these with older planning-branch versions.
- PR #27: https://github.com/rakib12301111-droid/master-world-vip/pull/27 — merged successfully by squash.
- Main integration commit: `94bbf5f35a3ff63480966a6be9a24a7c11d4077f`.
- Exact integration head `e2695483c49688f1d1fb5cf87e06f69c41d1233b` passed all seven PR CI workflows:
  - Update System run `46131544578`: PASS.
  - Member Finance Ledger disposable PostgreSQL runtime run `46131544570`: PASS.
  - Supabase Migration Safety run `46131544538`: PASS.
  - Disposable Backup/Restore run `46131544549`: PASS.
  - Full ordered disposable migration chain run `46131544520`: PASS, including schema objects, worker kill-switch/allowlist and synthetic customer-order-to-Member settlement checks.
  - Worker static check run `46131544568`: PASS.
  - Auto Work Static Safety run `46131544529`: PASS.
- These CI tests use isolated disposable databases and static checks; they do NOT apply migrations to Staging or Production, deploy the function, or prove live work execution.
- Current main Staging workflow requires the following Staging-only Actions secrets: `STAGING_SUPABASE_ACCESS_TOKEN`, `STAGING_SUPABASE_DB_URL`, `STAGING_BACKUP_ENCRYPTION_PASSPHRASE`, `STAGING_SUPABASE_ANON_KEY`, `STAGING_SUPABASE_URL`, and Owner/Admin/Member email + password pairs (`STAGING_OWNER_EMAIL`, `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_EMAIL`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_EMAIL`, `STAGING_MEMBER_PASSWORD`). It checks all three logins and distinct Auth user IDs before applying Staging migrations.
- The workflow is manual-dispatch-only; no available GitHub action dispatch operation was performed from this session. No Staging run is claimed successful.
- Staging Worker deployment is included in the workflow, but the function remains disabled unless its Staging function secret `MWVIP_WORKER_ENABLED=true` is deliberately configured after acceptance. Function secrets `SUPABASE_SERVICE_ROLE_KEY` and `MWVIP_WORKER_KEY` must be set in Staging.
- No verified 24/7 scheduler/cron is configured yet. Local worker task handlers support only bounded text cleanup, text quality report, JSON validation and CSV validation; they do not connect external paid customer projects or create revenue.
- Production migration, Production Worker, payments, deposits, withdrawals and payouts remain untouched/disabled. Exact Production migration phrase and separate release gates remain required.


## Section 37 — Opt-in Staging worker scheduler prepared (2026-11-28)

- Added `.github/workflows/staging-worker-scheduler.yml`, an opt-in five-minute Staging canary that POSTs one cycle to the deployed `project-automation-worker` Edge Function.
- Strictly pinned endpoint to Staging project ref `awatzrapqrteybgspqlq`; it refuses any other API host.
- Disabled by default. Requires repository variable `STAGING_WORKER_SCHEDULER_ENABLED=true` and Actions secret `STAGING_SUPABASE_SERVICE_ROLE_KEY`. Edge Function separately requires Staging secrets `SUPABASE_SERVICE_ROLE_KEY`, `MWVIP_WORKER_KEY`, and `MWVIP_WORKER_ENABLED=true`.
- Added `scripts/verify-staging-worker-scheduler.py` and wired it into the Worker CI workflow. The verifier initially caught a literal-match error in its own check; the check was corrected in commit `dc224e700db20f88a78c23adc87ced31dab2e554`. A fresh CI run is in progress; do not mark scheduler verifier PASS until that run finishes successfully.
- Scheduler must remain disabled until Staging backup/restore, migration, three distinct Auth logins, RBAC/RPC checks and Worker deployment all pass.
- This five-minute GitHub Actions scheduler is best-effort and not a guaranteed production 24/7 worker. Dedicated production-grade scheduling, heartbeat monitoring, alerting and recovery remain required.
- No Staging workflow dispatch or migration was performed. No Production database, worker activation, payment, deposit, withdrawal or payout action was performed.


## Section 38 — Staging scheduler verifier CI result (2026-11-28)

- Worker CI run `46131879321` on commit `dc224e700db20f88a78c23adc87ced31dab2e554`: **PASS**. Deno type check, Staging isolation/fail-closed checks, automation engine verifier, local work verifier, opt-in scheduler verifier and Admin/Member UI syntax all passed.
- An earlier scheduler-verifier attempt failed only because its static assertion did not include the shell variable's quote placement. The assertion was corrected and the fresh run passed.
- Scheduler code remains opt-in; no repository variable or service-role secret was set from this session, and no Edge Function enable secret was changed.
- The scheduler has not invoked a real Staging worker cycle. Staging Auth/migration workflow remains unrun; no live task completion is claimed.


## Section 39 — Current Staging acceptance blocker and safe next action (2026-11-28)

- Main integration remains present at commit `94bbf5f35a3ff63480966a6be9a24a7c11d4077f`; Local Work MVP and opt-in Staging scheduler code are in the repository.
- Latest documented Worker CI run `46131879321` is PASS. This is static/type/safety verification only; it does not prove Staging migration, Auth acceptance, Edge Function deployment or a live worker cycle.
- No successful Staging Migration/Auth workflow run is evidenced in this handover. The workflow must be manually dispatched by the repository owner from GitHub Actions on branch `main`; it checks Backup/Restore and all three password-grant logins with distinct Supabase Auth user IDs before it proceeds with migrations and Worker deployment.
- Required Staging-only repository secrets are the workflow's 11 named values: `STAGING_SUPABASE_ACCESS_TOKEN`, `STAGING_SUPABASE_DB_URL`, `STAGING_BACKUP_ENCRYPTION_PASSPHRASE`, `STAGING_SUPABASE_ANON_KEY`, `STAGING_SUPABASE_URL`, `STAGING_OWNER_EMAIL`, `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_EMAIL`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_EMAIL`, `STAGING_MEMBER_PASSWORD`. Never disclose secret values in chat or logs.
- Workflow link: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/validate-staging-supabase.yml . Run manually with branch `main`; inspect each job for Backup/Restore, three distinct Auth IDs/login, Migration, RBAC/RPC and Edge Function deployment success.
- The assistant's current GitHub connection has no workflow-dispatch action and cannot inspect encrypted secret values or create/verify Supabase Auth users. Therefore it cannot truthfully claim to have run or passed Staging acceptance; repository owner must perform the manual dispatch after verifying the 11 values and three distinct Auth user IDs.
- Keep `STAGING_WORKER_SCHEDULER_ENABLED` unset/false and do not set `STAGING_SUPABASE_SERVICE_ROLE_KEY` or enable Edge Function worker secrets until Staging acceptance passes. Afterward, configure the Staging-only worker secrets and deliberately enable the scheduler for a canary.
- Production migrations, Production worker, payments, deposits, withdrawals and payouts remain untouched/disabled. No Production migration without the exact separate approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.

## Section 40 — Authenticated AI Text Assistant UI integration prepared (2026-11-28)

- Feature branch: `feature/ai-assistant-ui-connection-20261128`.
- Existing AI Center now includes a Bengali/English prompt form, 12,000-character input cap, signed-in-user gate and invocation of the existing `ai-assistant` Supabase Edge Function.
- Response is rendered as plain text. Provider credentials are not placed in browser code. Voice and licensed image search remain explicitly pending.
- Added `scripts/verify-ai-assistant-ui.py` and wired it into the existing project worker/static CI workflow.
- Updated the manual Staging acceptance workflow to deploy `ai-assistant` only to the pinned Staging project after the existing backup/migration/Auth/RBAC gates pass; the workflow does not set the provider key.
- Update manifest now reports AI Text Assistant as `testing`, not Live.
- **Not yet verified:** AI_PROVIDER_API_KEY / optional provider configuration in Supabase Edge Function Secrets, deployment to Staging, live authenticated request/response, provider usage limits and rate limiting.
- Supabase connector access check returned an empty project list in this session; therefore direct Supabase project access is NOT connected/verified here. GitHub repository access is confirmed.
- No Supabase secret was read or changed. No Edge Function was deployed. No Staging or Production migration, worker activation, scheduler activation, payment or payout was performed.
- PR CI evidence on head `a1adaabeb03815801f321630ca1880f1ef074706`: Worker/static workflow run `46142055731` SUCCESS, including the new `Verify authenticated AI Center UI wiring` step; Supabase migration safety run `46142055696` SUCCESS; Auto Work Static Safety run `46142055704` SUCCESS; Update System run `46142055719` SUCCESS. These are code/static and migration-safety checks only; no Staging database/function was changed.
- Next safe step: PR CI on this feature branch; then Staging-only provider configuration/deployment and authenticated response acceptance after the Owner completes the required Staging Auth/backup workflow. Production remains untouched.

## Section 41 — AI Center published and proxy security hardened (2026-11-28)

- PR #31 merged to `main`; merge commit `e3e731fe0d79906682da9f5c1a7fc459d6f36f93`.
- GitHub Pages deployment run `46142293472` (run #801) completed **SUCCESS**, including its `Verify live GitHub Pages release` job. Published site: `https://rakib12301111-droid.github.io/master-world-vip/`.
- PR #32 merged to `main`; merge commit `2e9fabce01e75de80546a9165d363d0341f5c352`.
- AI proxy hardening: official GitHub Pages CORS origin only; authenticated Supabase session required; max output 1,200 tokens; 30-second upstream timeout; provider error diagnostics not exposed to browser.
- Worker CI run `46142408548` (run #88) **SUCCESS**, including Deno type-check of both Edge Functions and AI proxy security assertions.
- **Still not live-verified:** Staging `ai-assistant` deployment; `AI_PROVIDER_API_KEY` and provider/model configuration in Staging Edge Function Secrets; authenticated live AI response; durable per-user rate limiting/abuse controls. Do not enable broad public AI usage until rate limits and provider budget caps are in place.
- The AI UI is published, but the AI backend will return a configuration error until Staging deployment and provider secrets are completed.
- Staging acceptance workflow remains manual. Supabase connector can list the `MASTER-WORLD-VIP-STAGING` organization, but `list_projects` returned an empty list and `get_project` for the known Staging ref was denied; direct project-level Supabase access is unavailable in this session. No Supabase secrets were read/changed through the connector.
- No Staging/Production database migration, Production migration, worker/scheduler activation, payment, deposit, withdrawal or payout was performed. Production migration still requires the exact separate phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
- Next safe step: owner runs the Staging acceptance workflow on `main` after verifying all Staging-only secrets and three distinct Auth accounts; then configure AI provider secrets in Staging and verify a signed-in AI request. Keep scheduler disabled until all acceptance gates pass.

## Section 42 — Production Edge Function deployment evidence (2026-11-28)

- The existing repository workflow `.github/workflows/deploy-update-functions.yml` automatically ran after the AI proxy code merge because its push filter includes all `supabase/functions/**` changes.
- Production deployment workflow run `46142433581` (run #33) completed **SUCCESS**. It validated the configured Supabase deployment token, then completed the workflow step that deploys all repository Edge Functions to the pinned Production project ref `lztbbrzeuyjkuiyzrsxp`.
- This deployed Edge Function code only; no SQL migration or database schema change was executed by that workflow. The AI proxy is now deployed as code in Production, but provider-secret presence, real authenticated AI response, quota/billing controls and rate limiting remain unverified.
- GitHub Pages deployment run `46142456739` completed **SUCCESS**, including live release verification after the documentation updates.
- Worker CI run `46142433672` completed **SUCCESS** after the security hardening merge.
- **Important:** CORS origin restriction is not a substitute for durable per-user rate limiting. Do not advertise unlimited/free public AI access until server-side rate limits, abuse controls and provider spending caps are implemented and tested.
- No database migration, Production schema change, payment execution, deposit, withdrawal, payout, Worker scheduler activation or live task execution was performed. Staging acceptance remains manual and pending. Production migration still requires the exact separate phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.


## Section 43 — Staging Auth browser audit and Owner confirmation resend (2026-11-28)

- TinyFish browser access to Supabase Staging project `awatzrapqrteybgspqlq` was successfully established for a read-only audit. This is browser-session access; the Supabase connector's project API listing still returned no projects, so do not claim connector-level project access.
- Auth Users audit confirmed that all three expected distinct Staging accounts exist:
  - Owner `r94043908+owner@gmail.com`, UID `3601abbe-d194-473a-be6c-e90644fdba4f`.
  - Admin `r94043908@gmail.com`, UID `e82dfcac-a59d-4d8d-890f-47f9c78a8d84`.
  - Member `rakib12301111@gmail.com`, UID `d7b0f46e-9728-47b7-92e7-9a8de30e7efd`.
- Detail-panel confirmation audit: Admin and Member have confirmed timestamps and prior sign-ins; Owner has no confirmed timestamp and remains PENDING. Supabase shows an earlier confirmation email had been sent but not confirmed.
- A single explicit **Send confirmation email** action was executed for the exact Owner account. Supabase displayed a success toast: `Sent confirmation email to r94043908+owner@gmail.com`. No user email, password, metadata, role or other account was changed. The Owner must open the confirmation email and click its link; the browser operator did not and cannot confirm the account on the user's behalf.
- Important distinction: recovering the Gmail/Google account password does not reset the separate Supabase Auth password. GitHub Actions staging secrets `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, and `STAGING_MEMBER_PASSWORD` must each match the current Supabase Auth passwords. Never paste these values into chat or commit them.
- The prior Staging workflow Auth preflight failure remains unresolved. The new browser audit proves account existence and email-confirmation state only; it does not prove the Actions secret passwords or API key are correct. The two confirmed users still need successful password-grant preflight, and the Owner must first confirm email.
- No password reset, role assignment, migration preview/apply, backup run, Edge Function deployment, worker/scheduler activation, Production change, or payment action was performed in this audit.
- Next safe steps: Owner clicks the newly sent confirmation link; verify all three Staging Actions email/password secrets match their respective Supabase Auth credentials; then the repository owner manually dispatches the Staging-only workflow and checks encrypted backup + isolated restore, three logins/distinct UIDs, migration preview/apply, RBAC/RPC checks and function deployment. The GitHub Actions connector available in this session has no workflow-dispatch action, so no dispatch is claimed.
- Keep the worker scheduler disabled until Staging acceptance passes. Production migrations still require the exact separate approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.


## ২৫. ২৮ নভেম্বর ২০২৬ — সর্বশেষ Owner/Admin/Member mapping সংশোধন (প্রস্তুতি; Auth/Secrets এখনো আলাদাভাবে যাচাইযোগ্য)

ব্যবহারকারীর সর্বশেষ নির্দেশনা অনুযায়ী আগের role mapping supersede করে নিচের mapping নির্ধারণ করা হয়েছে:
- **OWNER:** `r01609066610@gmail.com` — নতুন যোগ করা Supabase Auth account; email confirmation এবং password login সফল হয়েছে—এমন প্রমাণ এখনো নেই।
- **OWNER UID:** `2e6f748e-06f5-4ba4-9a4a-b4752dc6b182` — owner-supplied Staging Auth UID.
- **ADMIN UID:** `d7b0f46e-9728-47b7-92e7-9a8de30e7efd` — owner-confirmed UID for `rakib12301111@gmail.com`.
- **MEMBER UID:** `e82dfcac-a59d-4d8d-890f-47f9c78a8d84` — owner-confirmed UID for `r94043908@gmail.com`.
- **ADMIN:** `rakib12301111@gmail.com` — ব্যবহারকারী স্পষ্টভাবে Admin হিসেবে নির্ধারণ করেছেন।
- **MEMBER:** `r94043908@gmail.com` — তিনটি পৃথক Staging test identity বজায় রাখার জন্য Member হিসেবে নির্ধারিত।

সংশোধিত RBAC migration Owner bootstrap-এ কেবল এই Owner email এবং `email_confirmed_at IS NOT NULL` থাকা Auth user-কে Owner করে। অনিশ্চিত/অপরিবর্তিত পুরোনো mapping প্রয়োগ করা যাবে না। GitHub Actions-এর `STAGING_OWNER_EMAIL`, `STAGING_ADMIN_EMAIL`, `STAGING_MEMBER_EMAIL` এবং সংশ্লিষ্ট password Secrets এখনো GitHub Settings-এ আলাদাভাবে যাচাই/আপডেট করতে হবে; assistant secret values পড়েনি বা পরিবর্তন করেনি। তিনটি account-এর password login, unique UID ও role RPC যাচাই না হওয়া পর্যন্ত Staging workflow migration/apply ধাপে এগোবে না।

**নিরাপত্তা অবস্থা:** এই পরিবর্তন Production database-এ প্রয়োগ করা হয়নি; কোনো Production migration, payment, worker বা scheduler চালু করা হয়নি। Auto Work এখনো live নয়। পরবর্তী নিরাপদ ধাপ হলো GitHub Actions Secrets-এ তিনটি exact email/password মিলিয়ে, Owner email confirmation নিশ্চিত করে Staging-only manual preflight চালানো।


## 28 নভেম্বর ২০২৬ — Migration fixture correction ও পুনঃপরীক্ষা

- Commit: `43ddaa6f85e0dc270c1ee15bddea819e6b13f423`
- পরিবর্তন: `.github/workflows/validate-migrations-disposable.yml`-এর fresh ও legacy disposable `auth.users` fixture-এ `email_confirmed_at timestamptz` যোগ করা হয়েছে। এটি test fixture-এর অসম্পূর্ণ schema সংশোধন; Production schema বা Auth data পরিবর্তন করে না।
- Disposable migration validation Run #46170433271: **success** — fresh এবং audited legacy-shape disposable database-এ সব migration apply, expected objects, worker kill-switch/handler allowlist এবং synthetic order-to-member settlement test সফল। [Run](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46170433271)
- Auto Work Static Safety Run #46170433224: **success**. [Run](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46170433224)
- Supabase migration safety Run #46170433190: **success**. [Run](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46170433190)
- আগের Run #46170018866-এর failure fixture-এ `email_confirmed_at` অনুপস্থিত থাকার কারণে হয়েছিল; সংশোধনের পর নতুন Run সব ধাপ পাস করেছে।

### এখনও লাইভের আগে বাধ্যতামূলক
- Staging Supabase-এর বাস্তব encrypted backup এবং আলাদা restore verification এখনও প্রমাণিত নয়; আগের isolated PostgreSQL backup/restore test বাস্তব Supabase restore-এর বিকল্প নয়।
- Owner/Admin/Member-এর তিনটি Staging Auth password-grant login ও email confirmation status এখনও যাচাই করা হয়নি।
- Staging-এ RBAC/RPC integration এবং real Worker cycle এখনও যাচাই করা হয়নি।
- GitHub Pages-এর main-branch deploy সফল হয়েছে, কিন্তু এই PR branch-এর পরিবর্তন main-এ merge/deploy হয়নি।
- Production migration, live payment collection/payout, worker ও 24/7 scheduler **বন্ধ** থাকবে যতক্ষণ না Staging gate ও পৃথক Production approval পূরণ হয়।


## 28 নভেম্বর ২০২৬ — PR #34 Merge ও Pages প্রকাশনা

- PR #34 সফলভাবে Squash Merge হয়েছে: [PR #34](https://github.com/rakib12301111-droid/master-world-vip/pull/34)
- Merge commit: `bb2c26edbff8572f08f7f64fb5fdd71ca761d776`.
- GitHub Pages deployment run #46170650713: **success**; published website content, Update Center audit link, manifest ও PWA cache verification সফল। [Deployment run](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46170650713)
- Main branch post-merge disposable migration validation #46170650762 এবং read-only database audit #46170650850 যাচাই চলমান/ফলাফলের অপেক্ষায় ছিল এই নোট লেখার সময়।
- Main branch DB Safety Pipeline #46170650749: Production Session Pooler URI এবং প্রয়োজনীয় backup secret validation সফল; encrypted Production logical backup তৈরি হচ্ছিল। এই run **Staging backup নয়** এবং এর restore/dry-run ধাপ শেষ না হওয়া পর্যন্ত ফলাফল pending। [DB Safety Pipeline](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46170650749)
- Staging acceptance workflow `.github/workflows/validate-staging-supabase.yml` এখনও manual-only। এটি প্রথমে Staging backup+isolated restore করে, এরপর তিনটি Auth password-grant login preflight পাস না করলে Staging migration preview/apply-তে যায় না। Owner-এর `STAGING_OWNER_PASSWORD` secret সঠিকভাবে সেট না হওয়া পর্যন্ত এই workflow নিরাপদে সম্পূর্ণ করা যাবে না।
- Supabase Staging/Production প্রকল্পের MCP read permission এই session-এ পাওয়া যায়নি; তাই Auth/RBAC live state সরাসরি Supabase connector দিয়ে যাচাই করা হয়নি।
- Production migration, live payment, Production Worker এবং 24/7 scheduler এখনো চালু করা হয়নি। Staging Auth/RBAC ও Worker acceptance এবং পৃথক Production safety/approval gate বাধ্যতামূলক।


## 28 নভেম্বর ২০২৬ — Production backup/restore সফল; Staging backup-only পথ

- Main DB Safety Pipeline Run #46170650749: **success**. Production Session Pooler URI/secret validation, encrypted full logical backup, decrypt-and-restore into a separate empty disposable PostgreSQL database, remote migration-history inspection, and pending Production migration dry-run all succeeded. No Production migration was applied. [Run](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46170650749)
- Encrypted artifact: `master-world-vip-encrypted-backup-46170650749`, Artifact ID `15273254048`, SHA-256 `6dc87845b52da8dd1fbf03329aa7fbbdb5de37271cf481e62315633c9ae2704e`, expires 2026-12-05 17:30:32 UTC. Download and retain securely before expiry.
- User requested Staging backup/restore without resetting Owner Auth password. Added manual-only workflow `.github/workflows/staging-backup-restore-only.yml` (commit `e8ec0b3e8d0a311b41030d219c8f8ef35246692c`). It only backs up the configured Staging project and restores into an isolated empty database; it does not run Auth login, migrations, RBAC, Worker, or Payment. Requires `STAGING_SUPABASE_DB_URL` and `STAGING_BACKUP_ENCRYPTION_PASSPHRASE`; does not require Owner/Admin/Member passwords. Run manually from Actions > MASTER WORLD VIP — Staging Backup and Restore Only.
- Staging Auth/RBAC still needs valid password-grant credentials for the three accounts. This separate acceptance step cannot be truthfully passed or bypassed without authenticating each account. Owner password reset is avoidable only if the existing correct Staging Auth password is already available and can be entered directly into the GitHub secret without sharing it in chat.
- Production migration, live payment, Worker and 24/7 scheduler remain disabled pending Staging acceptance and explicit Production authorization.


## ২৮ নভেম্বর ২০২৬ — Staging backup workflow environment-scope correction

- Workflow file: `.github/workflows/staging-backup-restore-only.yml`.
- Commit: `d5df35d0cec01dd7cb79b46675ace088abfc73d2`.
- Root cause confirmed from failed Run `46171127133`: workflow attempt `2` ran at `2026-11-28T17:33:38Z` on older commit `0408b89e2da3338351de06b63e1da26a206bc2fb`. It ran the backup step that referenced `PGHOST` before the later-step environment export could take effect. The reported `PGHOST: unbound variable` is a workflow shell environment-scope bug, not evidence of an incorrect database password.
- Follow-up correction: removed cross-step `GITHUB_ENV` dependency for the backup connection values. The backup step now parses the Session Pooler URI, writes shell-quoted exports to a runner-temporary file, sources that file in the same Bash step, and only then invokes `pg_dump`. Password remains masked; no secret values are printed or changed.
- The correction commit is newer than Run `46171127133`; that old run does not test the correction. The current GitHub Actions tool connection has no workflow-dispatch action, so no new run is claimed. Owner must manually dispatch the workflow on `main` and inspect its new Run ID.
- Until a post-commit run completes encrypted backup, decryption, isolated restore, non-empty table verification and artifact upload, Staging backup/restore remains **pending**. No Auth password reset, Staging migration, Production migration, payment, Worker or scheduler activation was performed.


## ২৮ নভেম্বর ২০২৬ — Staging backup Run #1-এর workflow source defect সংশোধন (runtime re-test pending)

- Workflow: `.github/workflows/staging-backup-restore-only.yml`.
- আগের main-branch source inspection-এ `Create encrypted Staging backup` ধাপে দুটি নির্দিষ্ট shell-generation defect পাওয়া গেছে:
  1. Python runner temp env file-এ export লাইনের শেষে newline-এর বদলে literal `\\n` লেখা হচ্ছিল। ফলে `source "$RUNNER_TEMP/pg.env"`-এ প্রতিটি variable আলাদা shell line হিসেবে নির্ভরযোগ্যভাবে load হচ্ছিল না।
  2. `docker run` command-এর তিনটি continuation line-এ একটির বদলে দুইটি backslash ছিল। Bash-এ এটি সঠিক line continuation নয় এবং backup command ভেঙে দিতে পারে।
- এই দুটো source-level defect-ই backup creation ব্যর্থ হওয়ার প্রত্যক্ষ সম্ভাব্য কারণ; তাই প্রথমে secret/password পরিবর্তনের প্রয়োজন নেই। Run #1-এর পূর্ণ job log এই session-এ পাওয়া যায়নি, তাই runtime log-এ একই error message দেখা গেছে বলে দাবি করা হচ্ছে না।
- সংশোধন: Python এখন প্রতিটি export-এর পরে প্রকৃত newline লেখে; Docker command continuation-এ প্রতিটি লাইনের শেষে একটি মাত্র backslash রাখা হয়েছে। Password masking, Staging project ref pinning, encryption এবং Production isolation অপরিবর্তিত।
- Fix commit: `b8cf9739a9f35b964c0ac3bd2b5c82c44e6333c6`.
- Workflow source: https://github.com/rakib12301111-droid/master-world-vip/blob/main/.github/workflows/staging-backup-restore-only.yml
- **এখনো pending:** এই commit-এর পর নতুন manual run-এর বাস্তব ফলাফল। Encrypted backup, decrypt/isolated restore এবং artifact upload সফল না হওয়া পর্যন্ত Staging backup/restore verified বলা যাবে না।
- Run #1-এর actual job log পাওয়া গেলে তার error line-এর সঙ্গে source diagnosis মিলিয়ে চূড়ান্ত runtime root cause নিশ্চিত করতে হবে। নতুন run-এর Run ID ছাড়া কোনো সফলতা দাবি করা যাবে না।
- কোনো Supabase/GitHub secret, database password বা passphrase পড়া/পরিবর্তন করা হয়নি। কোনো Auth password reset, Staging/Production migration, payment, Worker বা scheduler চালু করা হয়নি।


## ২৮ নভেম্বর ২০২৬ — Staging encrypted backup + isolated restore VERIFIED SUCCESS

- Workflow run: #2, Run ID `46172616466`.
- Result: `completed / success`; branch `main`; commit `04d02e41edb25df0f171c7e30441a03cdbd0d321`.
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46172616466
- Job ID: `141064183970`; all nine substantive steps completed successfully.
- Verified from job logs:
  - Staging-only inputs validated without printing credentials.
  - Isolated disposable PostgreSQL restore container started and later removed.
  - `pg_dump` created custom-format backup; OpenSSL AES-256-CBC with PBKDF2 encrypted it; plaintext `staging.dump` was removed.
  - Encrypted backup decrypted successfully.
  - 388 Supabase-only storage annotations were removed for compatibility with the isolated PostgreSQL restore target.
  - Restore into a separate empty database succeeded; restored non-system table count was greater than zero.
  - Encrypted backup and `restored_table_count.txt` uploaded successfully as artifact.
- Artifact: `mwvip-staging-encrypted-backup-46172616466`; Artifact ID `15273804731`; size 348,865 bytes; SHA-256 `0f9b27e56af82f7270b9cb5868d849a942f1dadde10a9dff3837e5f15d5d5934`; expires 2026-12-05 17:51:43 UTC.
- Artifact link: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46172616466/artifacts/15273804731
- Warning only: GitHub reports Node.js 20 deprecation for `actions/checkout@v4` and `actions/upload-artifact@v4`, forced onto Node.js 24. This did not fail the run and is not the backup/restore root cause.
- Status: **Staging encrypted backup creation + isolated restore + evidence upload verified successful.** The previous Run #1 failure was fixed by correcting the generated env-file newline and Bash Docker command continuations.
- Scope: This is a Staging backup/restore test, not Production migration or live-system activation. No Production migration, Auth password reset, payment, worker, or scheduler was executed.


## ২৮ নভেম্বর ২০২৬ — Staging Auth identity guard প্রস্তুত (PR review pending)

- বর্তমান Owner-confirmed Staging identity mapping-কে authoritative ধরা হবে; পুরোনো Section 43-এ থাকা আগের Owner/Admin/Member email ও UID mapping **superseded / আর ব্যবহারযোগ্য নয়**:
  - Owner: `r01609066610@gmail.com` — UID `2e6f748e-06f5-4ba4-9a4a-b4752dc6b182`
  - Admin: `rakib12301111@gmail.com` — UID `d7b0f46e-9728-47b7-92e7-9a8de30e7efd`
  - Member: `r94043908@gmail.com` — UID `e82dfcac-a59d-4d8d-890f-47f9c78a8d84`
- `.github/workflows/validate-staging-supabase.yml`-এ নিরাপত্তা guard যোগ করা হয়েছে:
  1. Auth preflight-এ GitHub email Secrets তিনটি Owner-confirmed email-এর সঙ্গে exact match না করলে workflow থামবে—কোনো migration হবে না।
  2. Password-grant login-এর JWT থেকে পাওয়া তিনটি `sub` UID প্রত্যাশিত UID-এর সঙ্গে না মিললে Owner RPC দিয়ে Admin/Member role assignment হবে না।
  3. Existing three-account distinctness এবং Owner/Admin/Member role RPC checks বহাল আছে।
- Change commit on review branch: `802fa7898dcd7d0f016b4319a61fe6212c520c1c`.
- Branch: `staging-auth-identity-guard-20261128`. Pull request review/CI এখনো pending; main-এ merge হয়েছে বলা যাবে না।
- এই পরিবর্তন GitHub Secrets-এর কোনো value পড়েনি বা বদলায়নি। কোনো password reset, Auth confirmation, Staging migration, Production migration, payment, Worker বা scheduler action করা হয়নি।
- **বর্তমান বাধা:** Owner account-এর email confirmation এবং তিনটি `STAGING_*_PASSWORD` Secret-এর সঠিক Supabase Auth password দিয়ে login সফল হওয়া এখনো বাস্তব run-এ প্রমাণিত নয়। Gmail password Supabase Auth password-এর বিকল্প নয়।
- আগের Staging encrypted backup + isolated restore Run `46172616466` সফল; সেটি আলাদাভাবে verified এবং পুনরায় চালানোর প্রয়োজন নেই।
- পরবর্তী নিরাপদ ধাপ: PR review/merge-এর পর Owner নিশ্চিতকরণ ও তিনটি Auth password Secrets সঠিক করে Staging-only workflow manual dispatch; তারপর তিনটি login, exact UID, role RPC এবং Admin-only RPC authorization evidence পরীক্ষা। Production migration-এর জন্য পৃথক exact approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS` অপরিবর্তিতভাবে আবশ্যক।


## ২৮ নভেম্বর ২০২৬ — Staging Auth identity guard merged ও main CI প্রকাশনা যাচাই

- PR #36 `Guard Staging Auth acceptance with confirmed identities` সফলভাবে squash-merge হয়েছে: https://github.com/rakib12301111-droid/master-world-vip/pull/36
- Merge commit: `fb3d6d8f85ced4feec4a89c6b557326222c18944`.
- Main-branch post-merge checks সব **success**:
  - `static-migration-safety` — success.
  - উভয় `build` job — success.
  - উভয় `deploy` job — success.
  - `Verify live GitHub Pages release` — success; published content, Update Center audit link, manifest ও PWA cache check পাস।
- Main branch-এ এখন তিনটি exact confirmed email এবং তিনটি expected Auth UID guard কার্যকর। Email mismatch হলে Auth preflight-এ থামে; JWT UID mismatch হলে Owner RPC role assignment-এর আগেই থামে।
- Live Staging Auth acceptance এখনো **pending**: workflow manual-only; Owner email confirmation এবং তিনটি Supabase Auth password-grant login বাস্তবভাবে সফল হওয়ার প্রমাণ প্রয়োজন। GitHub Secrets values assistant পড়েনি/বদলায়নি।
- Staging backup + isolated restore Run `46172616466` আগেই সফল; এই পরিবর্তনে সেটি পুনরায় চালানো হয়নি।
- Production migration, payment, Worker execution এবং 24/7 scheduler চালু করা হয়নি। Production migration-এর পৃথক exact approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS` বাধ্যতামূলক।


## ২৯ নভেম্বর ২০২৬ — Read-only Staging Auth preflight workflow প্রস্তুত (PR review pending)

- নতুন manual-only workflow: `.github/workflows/staging-auth-preflight-only.yml`.
- উদ্দেশ্য: Staging database migration/role assignment/Worker deployment-এর আগে Owner, Admin ও Member-এর password-grant login, exact email, exact expected Auth UID এবং email confirmation timestamp যাচাই করা।
- Expected identity:
  - Owner: `r01609066610@gmail.com` / `2e6f748e-06f5-4ba4-9a4a-b4752dc6b182`
  - Admin: `rakib12301111@gmail.com` / `d7b0f46e-9728-47b7-92e7-9a8de30e7efd`
  - Member: `r94043908@gmail.com` / `e82dfcac-a59d-4d8d-890f-47f9c78a8d84`
- Workflow শুধু Auth password-grant API ব্যবহার করে; database URL/access token/service-role key লাগে না। কোনো DB backup/migration, role change, Worker/AI function deployment, payment বা Production operation করে না। Response body/token/password log-এ প্রকাশ করে না; temporary response files মুছে ফেলে।
- Required existing GitHub Actions secrets: `STAGING_SUPABASE_URL`, `STAGING_SUPABASE_ANON_KEY`, `STAGING_OWNER_EMAIL/PASSWORD`, `STAGING_ADMIN_EMAIL/PASSWORD`, `STAGING_MEMBER_EMAIL/PASSWORD`.
- Email/password secrets-এর values এই কাজের সময় পড়া বা পরিবর্তন করা হয়নি। Gmail password নয়, প্রতিটি Staging Supabase Auth account-এর নিজস্ব password ব্যবহার করতে হবে।
- Change commit: `c4ebf9c5de63c84feba9975701d5529c2f3d0768`, branch `staging-auth-preflight-only-20261129`. PR review/CI pending; main-এ merged বা live-tested বলা যাবে না।
- **Blocking external action:** Owner account-এর Staging Auth email confirmed হতে হবে এবং তিনটি Auth password সঠিক GitHub Secrets-এ থাকতে হবে। Assistant GitHub secrets API-তে access পায় না এবং password reset/confirmation অনুমান করে করবে না।
- PR merge/CI pass-এর পর GitHub Actions থেকে `MASTER WORLD VIP — Staging Auth Preflight Only` manually run করতে হবে। তিনটি PASS না পাওয়া পর্যন্ত full Staging migration/RBAC/Worker acceptance workflow চালানো যাবে না।
- Production migration, payment, Worker execution এবং 24/7 scheduler বন্ধ থাকবে; Production migration-এর exact approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS` অপরিবর্তিত।


## ২৯ নভেম্বর ২০২৬ — Read-only Staging Auth preflight merged

- PR #37 `Add read-only Staging Auth preflight before acceptance` squash-merge হয়েছে: https://github.com/rakib12301111-droid/master-world-vip/pull/37
- Merge commit: `4b3f7dd395272b3ecff9d355322dbbb6d0ceeeb8`.
- PR-এর `static-migration-safety` check success: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46173892016/job/141068158887
- নতুন workflow `.github/workflows/staging-auth-preflight-only.yml` এখন main-এ আছে। এটি শুধু Staging Auth password-grant login, exact email/UID এবং confirmation timestamp যাচাই করে; DB/migration/role/Worker/payment/Production পরিবর্তন করে না।
- Static safety check-এর সব ধাপ সফল হয়েছে; তবে নতুন Auth workflow-টি এখনো manually dispatch হয়নি। কোনো login success দাবি করা হচ্ছে না।
- পরবর্তী পদক্ষেপ: Actions > `MASTER WORLD VIP — Staging Auth Preflight Only` > Run workflow > branch `main`. Run-এর আগে নিশ্চিত করতে হবে Owner email Staging Auth-এ confirmed এবং প্রয়োজনীয় GitHub secrets-এ তিনটি Supabase Auth password সঠিক আছে।
- Assistant GitHub Secrets values পড়েনি বা পরিবর্তন করেনি; কোনো password reset বা email confirmation action করেনি।
- তিনটি Auth login/UID/confirmation PASS হওয়ার পরই full Staging workflow চালিয়ে RBAC এবং Worker deployment/disabled-state পরীক্ষা করা যাবে। Production migration, live payment, Worker execution ও 24/7 scheduler এখনো বন্ধ।


## ২৯ নভেম্বর ২০২৬ — Auth preflight auto-runs after its own workflow change (PR review pending)

- Read-only workflow `.github/workflows/staging-auth-preflight-only.yml`-এ `push` trigger যোগ করা হয়েছে: শুধু `main` branch-এ এই workflow file পরিবর্তিত হলে preflight স্বয়ংক্রিয়ভাবে চলে; `workflow_dispatch` manual trigger-ও বহাল।
- উদ্দেশ্য: PR merge-এর পর GitHub Actions UI-তে আলাদা করে Run workflow চাপার অপেক্ষা না করে Staging Auth secret/configuration readiness নিরাপদে যাচাই করা।
- এই workflow কেবল Staging Supabase Auth password-grant login, exact email/UID ও email confirmation timestamp পরীক্ষা করে। DB, schema, role, Worker, payment বা Production state পরিবর্তন করে না।
- Trigger change commit: `5365cd6002ffcbb70db243ed2675b0db3c3ba1de`, branch `staging-auth-auto-preflight-on-merge-20261129`; PR review/CI pending. Main-এ merge বা runtime success এখনো দাবি করা হচ্ছে না।
- Missing/incorrect GitHub Secrets থাকলে workflow শুধু সংশ্লিষ্ট account preflight-এ fail করবে; কোনো secret value log করবে না। তিনটি account PASS না হওয়া পর্যন্ত full Staging acceptance workflow চালানো যাবে না।
- বাস্তব Work & Earn revenue readiness audit:
  - `project-automation-worker`-এর বর্তমান source read-only system health / project usage / work-order validation এবং local text/JSON/CSV processing করে; response-এ `revenue_enabled:false`, কোনো external/financial side effect নেই।
  - Worker source-এ customer paid order delivery বা provider-verified settlement implementation নেই।
  - বর্তমান SSLCommerz Edge Functions `facebook_setup_orders` নির্দিষ্ট service checkout-এ সীমাবদ্ধ; default mode `sandbox`; sandbox validation paid হিসেবে গণ্য হয় না।
  - Work & Earn ledger schema নিজেই বলে provider-verified payment event/reconciliation ছাড়া settlement নয়; payout/refund workflow internal requests only, টাকা স্থানান্তর করে না।
  - তাই বর্তমান কোড/প্রমাণ দিয়ে Member earnings বা Owner profit real/live বলা যাবে না; fabricated orders, fake balance বা guaranteed earning দেখানো নিষিদ্ধ।
- বাস্তব আয়ের আগে আবশ্যক: (1) customer-facing order catalog ও real customer acquisition; (2) provider-approved live merchant account/credentials and live payment verification; (3) contracted/authorized deliverable sources, scope/quality review and acceptance; (4) payment-to-order idempotent reconciliation; (5) Member payable + Owner commission policy calculation, refund reserve, payout rail verification; (6) security/RLS/RBAC, dispute/refund, tax/fee and operational monitoring; (7) successful end-to-end live low-value transaction with user approval.
- User commission policy to preserve in implementation: high-volume USD work 35%, ordinary BDT work 20%, Owner profit only from actual settled net income after provider fee, tax, operating costs and restricted refund reserve. Current schema's single 20% BDT setting does not yet implement the USD/BDT differentiated policy.
- No live payment, customer order, payout, production migration, Worker activation or 24/7 scheduler action was performed. Production migration remains separately gated by `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.


## ২৯ নভেম্বর ২০২৬ — Auth preflight root cause identified; email-secret dependency being removed

- Auto-triggered Auth preflight run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46174331517
- Job log evidence: the first validation step failed with `STAGING_ADMIN_EMAIL does not match the confirmed identity mapping`. Password-grant step was skipped. No password was tested, no migration/role/worker/payment action occurred.
- Root cause at this stage: the GitHub Actions email Secret `STAGING_ADMIN_EMAIL` does not equal the confirmed Admin email `rakib12301111@gmail.com`. The secret value itself is masked and was not read or disclosed.
- Fix in review branch `pin-staging-auth-emails-to-confirmed-ids-20261129`: remove the three mutable email Secrets from both Auth workflows and pin the Owner/Admin/Member email addresses directly to the Owner-confirmed identities in source. This avoids stale email secrets causing a false preflight failure; only the three Supabase Auth password secrets remain necessary.
- Updated workflows: `.github/workflows/staging-auth-preflight-only.yml` and `.github/workflows/validate-staging-supabase.yml`. This is a configuration/code guard only; it does not change any Auth user or password.
- PR/CI review pending. After merge, the narrow push trigger should automatically re-run read-only Auth preflight. Password login still requires correct `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD` and confirmed Owner email.
- Do not ask for or paste passwords into chat. Update only the GitHub repository Actions Secrets if a password is missing/wrong.


## ২৯ নভেম্বর ২০২৬ — Pinned-email Auth preflight runtime result (password credentials rejected)

- PR #39 `Pin Staging Auth emails to confirmed Owner/Admin/Member identities` merged; merge commit `61dac1d6c32691487f9fb4bef134bfdedb5df679`.
- Static Migration Safety check passed before merge.
- The narrow push trigger automatically ran the read-only Auth preflight: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46174513652
- Job `Verify confirmed Staging Owner, Admin and Member logins`, ID `141070074887`.
- First validation step passed: Staging URL/project-ref binding and pinned Owner/Admin/Member emails match the confirmed identities. This proves the earlier mutable `STAGING_ADMIN_EMAIL` mismatch has been eliminated.
- Password-grant step then attempted all three accounts. Logs safely report:
  - Owner login rejected: account or Supabase Auth password rejected.
  - Admin login rejected: account or Supabase Auth password rejected.
  - Member login rejected: account or Supabase Auth password rejected.
- No raw Auth response body, password, API key or token was printed. This result does not distinguish an incorrect password from an account not existing in this Staging project; all three need their Staging Auth account/password confirmed. Email-not-confirmed was not the safe error category returned.
- No DB migration, role change, Worker deployment/execution, payment, payout, Production change or scheduler action occurred. Auth preflight is read-only.
- Next required action: set/reset the password for each of the three existing Staging Supabase Auth users using Supabase Auth account recovery/admin process; then update GitHub Actions secrets `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD` with those Staging Auth passwords. Never paste passwords into chat. Do not use Gmail passwords unless intentionally identical to the Supabase Auth password.
- After the secrets are corrected, rerun `MASTER WORLD VIP — Staging Auth Preflight Only`. Continue only when all three exact email/UID/confirmed-account checks PASS.
- Real revenue status remains NOT LIVE: current worker only runs read-only checks/local text/JSON/CSV processing; payment integration is Facebook Setup-specific and sandbox by default; no verified live customer Work & Earn orders, settled revenue, member payout or Owner profit are evidenced. Do not activate financial Worker or 24/7 scheduler before verified provider settlement, customer contracts/orders, refund reserves, and end-to-end tests.
- Production migration remains gated by exact approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`; no such approval was given.


## ২৯ নভেম্বর ২০২৬ — Supabase Dashboard screenshot: Production/Staging project distinction

- User-provided Authentication > Users screenshot shows project label beginning `MASTER-WORLD-...` and environment label `PRODUCTION`; it is not evidence that the Staging project was selected.
- The three confirmed identity mappings remain:
  - Owner: `r01609066610@gmail.com` — `2e6f748e-06f5-4ba4-9a4a-b4752dc6b182`
  - Admin: `rakib12301111@gmail.com` — `d7b0f46e-9728-47b7-92e7-9a8de30e7efd`
  - Member: `r94043908@gmail.com` — `e82dfcac-a59d-4d8d-890f-47f9c78a8d84`
- Do not change passwords, users, roles, or data in Production while resolving the Staging Auth preflight.
- Assistant Supabase connector returned an empty project list for the current connection; a read-only query against Staging was denied with permission error. Therefore no direct Supabase Auth user lookup or password reset was performed.
- Next safe action: user must select the Staging Supabase project (ref `awatzrapqrteybgspqlq`) in the dashboard project selector and inspect Authentication > Users for the three exact email/UID pairs. If the dashboard shows Production, stop and do not reset any password.
- After Staging account existence/UID/confirmation are verified, reset only Staging Auth passwords if needed, update GitHub Actions secrets `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD`, and rerun the read-only Auth preflight. Never request passwords in chat.


---

## 29 নভেম্বর ২০২৬ — Staging Auth ও Backup পুনরায় যাচাই

### Staging Auth Users — read-only browser verification
- Project: `MASTER-WORLD-VIP-STAGING`
- Project Ref: `awatzrapqrteybgspqlq`
- Browser verification run: https://agent.tinyfish.ai/runs/5ee73318-25cf-4cc5-a55c-c47b1a89cf63
- Auth > Users পেজ খোলা গেছে; কোনো access/login error হয়নি।
- নিচের তিনটি email Auth Users তালিকায় উপস্থিত:
  - Owner: `r01609066610@gmail.com`
  - Admin: `rakib12301111@gmail.com`
  - Member: `r94043908@gmail.com`
- পেজে মোট আনুমানিক ১০ users দেখিয়েছে।
- এই পরীক্ষা শুধু Auth user records উপস্থিতি নিশ্চিত করে; password-grant login সফলতা বা role/authorization সঠিকতা প্রমাণ করে না।
- কোনো user create/edit/delete/password reset, SQL, migration বা settings পরিবর্তন করা হয়নি।
- Production project `lztbbrzeuyjkuiyzrsxp` এই পরীক্ষায় খোলা/পরিবর্তন করা হয়নি।

### সর্বশেষ Staging Backup & Restore workflow
- Run #4 / Run ID: `46178059761`
- Commit: `6bacf2d9cd2e0a04c69bb80441bbb61fba45f846`
- Conclusion: `success`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46178059761
- এই workflow সফল হওয়া Staging backup/restore workflow-এর ফল; এটি Production migration apply বা live app earning/payment readiness প্রমাণ করে না।

### অবশিষ্ট যাচাই
1. তিনটি Staging Auth account-এর password login আলাদাভাবে সফল কি না যাচাই করতে হবে; password কখনো চ্যাটে পাঠানো যাবে না।
2. Owner/Admin/Member role mapping এবং app-level authorization পরীক্ষা বাকি।
3. বর্তমান schema/RLS/required RPCs এবং Member Hub/Admin Center runtime errors যাচাই বাকি।
4. Auto Work এখনও সীমিত read-only ও local text/JSON/CSV processing; live customer orders, settled revenue ও payouts প্রমাণিত নয়।
5. Production migration apply করা হয়নি; explicit safety gate/approval ছাড়া apply করা যাবে না।


---

## 29 November 2026 — Staging Auth, RBAC and execution acceptance update

### Staging Auth password preflight — FAILED (credentials need owner action)
- Workflow Run #2: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46174513652
- Pinned Staging project ref: `awatzrapqrteybgspqlq`; identity/email/UID mapping validation passed.
- Password-grant login rejected all three Staging accounts with the Auth `invalid_credentials` family: Owner, Admin and Member.
- The workflow did not expose any password or token. This does not establish whether each secret contains an outdated password or whether the corresponding Auth account password needs to be reset in that Staging project.
- Required owner action: set `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, and `STAGING_MEMBER_PASSWORD` to the exact current Supabase Auth passwords for the three pinned Staging accounts, then rerun the read-only Auth preflight. Do not use Gmail passwords. Never put values in chat or this file.
- No role mutation, migration, Worker deployment, payment, or Production action occurred.

### New isolated RBAC acceptance test — PR #40
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/40
- Branch: `fix/staging-rbac-permission-acceptance`
- Added `supabase/tests/owner-admin-member-rbac-runtime.sql` and wired it into `.github/workflows/validate-migrations-disposable.yml` for both fresh and audited legacy disposable databases.
- Uses three synthetic `.invalid` identities and rolls back fixtures. Verifies Owner-only role grants/audit reads, Admin and Member denial of role escalation, immutable Owner role, and denial of direct role/audit table access and anonymous privileged RPC access.
- PR is draft and must not be merged until its disposable validation run succeeds and code review is complete. No Staging/Production schema was changed.

### Worker and customer/payment status — unchanged, evidence-backed limits
- Existing disposable Worker tests cover the fail-closed allowlist, task claim/lease, retry/dead-letter, budget reservation/release, audit and emergency stop. Implemented business-facing handlers remain read-only; local text/JSON/CSV processors do not create external paid work or real earnings.
- Existing synthetic order-to-Member-settlement tests validate internal state/ledger invariants only. No official provider sandbox credentials, merchant approval or webhook signing credentials are available; no external payment or settlement test is claimed.
- Production migration, live Worker activation, live checkout, collection, refund and payout remain disabled/not authorized.

### Next exact sequence
1. Owner updates the three Staging Auth password secrets privately in GitHub Actions secrets.
2. Rerun Staging Auth preflight and verify each email + pinned Auth UID.
3. Run real Staging RPC permission tests for the three authenticated identities; synthetic RBAC test does not replace this.
4. Obtain official payment-provider sandbox access before provider integration tests.
5. Extend Worker only with reviewed task-specific handlers, customer scope, budget, idempotency, audit and acceptance evidence. Keep Production stopped.


---

## ২৯ নভেম্বর ২০২৬ — Staging Auth recovery ও constraint diagnostics আপডেট

- PR #41 `Diagnose Staging Auth recovery and identify unvalidated database constraints` squash-merge হয়েছে।
- Merge commit: `46873760ba939b027c6ec43ab01c04dc892a7252`
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/41
- Static migration-safety workflow Run #502 সফল: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46184022248
- নতুন workflow `.github/workflows/staging-auth-password-recovery.yml` যোগ হয়েছে। এটি কেবল fixed Staging project ref `awatzrapqrteybgspqlq`-এ Owner/Admin/Member-এর মধ্যে নির্বাচিত account-এর recovery email পাঠানোর manual workflow। এটি password নিজে সেট করে না; mailbox-এর recovery link ব্যবহার করে account holder নতুন password সেট করবেন, তারপর matching `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD` GitHub Actions secret update করতে হবে।
- Recovery workflow-এর প্রয়োজনীয় GitHub secrets: `STAGING_SUPABASE_URL`, `STAGING_SUPABASE_ANON_KEY`; এই secret values assistant পড়েনি এবং উপস্থিতি যাচাই হয়নি। GitHub Actions-এ workflow dispatch সফল না হওয়া পর্যন্ত recovery email পাঠানো হয়েছে দাবি করা যাবে না।
- `.github/workflows/database-health-monitor.yml`-এর read-only report এখন unvalidated constraint-এর schema/table/name/type/definition এবং DB identity metadata সংগ্রহ করবে। এটি constraint alter/validate/drop করে না।
- পূর্ববর্তী health run #2 (`46182471824`) একটি unvalidated constraint পেয়ে failed হয়েছিল; artifact `master-world-vip-db-health-46182471824`-এ আগের সংক্ষিপ্ত রিপোর্ট আছে। নির্দিষ্ট constraint-এর নাম এখনো উদ্ধার/যাচাই হয়নি।
- Supabase connector-এর মাধ্যমে Staging project `awatzrapqrteybgspqlq`-এ সরাসরি read-only query করার চেষ্টা permission denied হয়েছে; তাই assistant সরাসরি Auth users/password reset বা constraint query করতে পারেনি।
- কোনো password reset, recovery email send, Auth user/role change, SQL/constraint change, migration, Worker, payment বা Production action সম্পাদিত হয়নি।
- পরবর্তী পদক্ষেপ: GitHub Actions > `MASTER WORLD VIP — Staging Auth Password Recovery Email` > Run workflow থেকে Owner/Admin/Member account একে একে নির্বাচন করে চালান; সংশ্লিষ্ট mailbox-এ recovery email না এলে Staging Auth SMTP/redirect configuration যাচাই করুন। তারপর তিনটি password secret update করে `MASTER WORLD VIP — Staging Auth Preflight Only` চালান।
- Database health monitor-এর পরবর্তী read-only artifact থেকে নির্দিষ্ট constraint শনাক্ত করুন। Constraint type/definition, সংশ্লিষ্ট table data এবং DB target নিশ্চিত না করে `VALIDATE CONSTRAINT`, `ALTER TABLE`, drop বা migration চালাবেন না।
- Production migration approval gate `APPLY-MASTER-WORLD-VIP-MIGRATIONS` অপরিবর্তিত; এই আপডেট Production-এ কোনো পরিবর্তন করেনি।


---

## ২৯ নভেম্বর ২০২৬ — Member Staging Auth recovery HTTP 429 ও সংশোধন

- User-provided log corresponds to Member recovery workflow Run ID `46184491718`: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46184491718. Selected account `member`; Staging Auth returned HTTP 429; response body was intentionally not printed, so exact internal error code (`over_email_send_rate_limit` vs `over_request_rate_limit`) is not proven from this run alone.
- Owner recovery request Run ID `46184332875` completed successfully; job log shows `ACCOUNT: owner` and endpoint accepted request: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46184332875.
- Admin recovery request Run ID `46184425586` completed successfully; job log shows `ACCOUNT: admin` and endpoint accepted request: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46184425586.
- Supabase official documentation states the built-in hosted email provider sends at most 2 Auth emails per hour across the project while Confirm email is enabled; it only sends to organization team-member addresses. HTTP 429 can also represent IP request rate limiting. Thus the project email quota is the leading explanation after two accepted recovery requests, but exact 429 code from the Member run remains unverified. Custom SMTP/Send Email hook is required for arbitrary recipient delivery/higher email quota.
- Recovery workflow updated on `main` to parse the non-secret Supabase error code from the response locally and provide distinct guidance for `over_email_send_rate_limit` and `over_request_rate_limit`; response body is never printed. It does not automatically retry or send duplicate email requests. The response temp file is cleaned with an EXIT trap.
- Workflow update commit: `7cbcecc2818d16291d60047ef6445471f21dde86`.
- No password reset or change was performed. A successful recovery request means Auth accepted the request; it does not prove email delivery or password update. Member login remains unverified until the user completes the recovery link, updates `STAGING_MEMBER_PASSWORD`, and the Staging Auth preflight passes.
- Next safe action: do not rerun Member recovery repeatedly. Wait at least 60 minutes from the last accepted Auth email and try once only if using an authorized recipient; if Member address is not an organization team-member address, configure custom SMTP first. The built-in service may still refuse the Member address even after quota resets.
- No Staging/Production database, Auth user/role, Worker, payment or migration was changed. Production remains untouched.

---

## ২৯ নভেম্বর ২০২৬ — Staging Custom SMTP প্রস্তুতি ও Recovery cooldown hardening

- Custom SMTP setup নির্দেশিকা যোগ: `docs/STAGING_CUSTOM_SMTP_SETUP_BN.md`
  - File: https://github.com/rakib12301111-droid/master-world-vip/blob/main/docs/STAGING_CUSTOM_SMTP_SETUP_BN.md
  - Commit: `721981e4703a61d0534dae77528815a32fef232b`
- নির্দেশিকায় কেবল Staging project ref `awatzrapqrteybgspqlq`-এ Custom SMTP configure, sender/domain verification, SPF/DKIM/DMARC, Auth Hooks, Rate Limits, redirect URL এবং একবারের Member recovery test-এর ধাপ নথিভুক্ত।
- Recovery workflow hardening commit: `29749ebf9122cf30977f0ace5a92ebfe6872b147`
  - Workflow: https://github.com/rakib12301111-droid/master-world-vip/blob/main/.github/workflows/staging-auth-password-recovery.yml
  - এখন GitHub Actions API-তে আগের recovery workflow dispatch পরীক্ষা করে গত ৬০ মিনিটে আরেকটি dispatch থাকলে request পাঠানোর আগেই fail-closed বন্ধ করে। `actions: read` permission ছাড়া অন্য কোনো অতিরিক্ত permission দেওয়া হয়নি।
  - পূর্বের HTTP 429 error-code distinction, response-body secrecy, temporary response file cleanup এবং no-auto-retry আচরণ বজায় আছে।
- এই code/documentation commits Supabase SMTP settings নিজে পরিবর্তন করেনি; SMTP provider credentials/verified sender এখনও Owner-কে Supabase Dashboard-এর Staging project-এ secureভাবে configure করতে হবে। কোনো SMTP password/token GitHub বা handover-এ রাখা হয়নি।
- Custom SMTP চালু হওয়ার পরও workflow-এর HTTP 2xx শুধু recovery request accepted বোঝায়; email delivered বা password changed প্রমাণ করে না। Provider delivery log + Member mailbox + পরবর্তী Auth Preflight PASS প্রয়োজন।
- পরবর্তী নির্দিষ্ট ধাপ: Staging Dashboard-এ Custom SMTP configure করে save/verify করুন; তারপর cooldown পার হলে Member recovery workflow একবার চালান। Recovery link দিয়ে Member password সেট হলে কেবল `STAGING_MEMBER_PASSWORD` secret update করে Staging Auth Preflight চালাতে হবে।
- No Staging/Production Auth user/password/role, database schema, migration, Worker, payment বা Production resource changed. Production migration gate অপরিবর্তিত।


---

## ২৯ নভেম্বর ২০২৬ — দিনের কাজের সমাপ্তি ও পরবর্তী শুরুর স্থান

### আজকের সম্পন্ন GitHub কাজ
1. Staging Custom SMTP-এর জন্য বাংলা নির্দেশিকা তৈরি ও `docs/STAGING_CUSTOM_SMTP_SETUP_BN.md`-এ commit করা হয়েছে।
   - Commit: `721981e4703a61d0534dae77528815a32fef232b`
   - File: https://github.com/rakib12301111-droid/master-world-vip/blob/main/docs/STAGING_CUSTOM_SMTP_SETUP_BN.md
2. Staging Auth recovery workflow-এ ৬০ মিনিটের cooldown guard যোগ করা হয়েছে, যাতে একই project-এর recovery email request ঘন ঘন পাঠিয়ে quota/rate limit আরও না বাড়ে।
   - Commit: `29749ebf9122cf30977f0ace5a92ebfe6872b147`
   - File: https://github.com/rakib12301111-droid/master-world-vip/blob/main/.github/workflows/staging-auth-password-recovery.yml
   - গত ৬০ মিনিটে পূর্ববর্তী recovery workflow dispatch থাকলে নতুন request fail-closed হবে; response body/secret log করা হয় না; automatic retry নেই।
3. এই কাজগুলোর সারাংশ, প্রমাণ, সীমাবদ্ধতা ও পরবর্তী পদক্ষেপ এই handover-এ সংরক্ষণ করা হলো।

### আজ যা এখনো সম্পন্ন হয়নি
- Supabase Dashboard-এর Staging project-এ Custom SMTP settings এখনো configure/save করা হয়নি।
- SMTP provider account, verified sender/domain ও DNS SPF/DKIM (প্রয়োজনে DMARC) যাচাই এখনো বাকি।
- Owner/Admin recovery workflow request accepted হলেও mailbox-এ email পৌঁছেছে—এমন delivery evidence নেই।
- Member recovery-তে HTTP 429 হয়েছিল; response body ইচ্ছাকৃতভাবে প্রকাশ না করায় সুনির্দিষ্ট rate-limit error code প্রমাণিত নয়।
- Member password recovery সম্পন্ন, GitHub secret `STAGING_MEMBER_PASSWORD` update, এবং তিন account-এর Auth preflight PASS—কোনোটিই এখনো প্রমাণিত নয়।
- Custom SMTP-এর পর provider delivery log ও Member mailbox-এ email পাওয়া যাচাই না করে recovery সফল বলা যাবে না।
- Production project/database-এ কোনো পরিবর্তন করা হয়নি; Production migration approval gate অপরিবর্তিত।

### আগামীকাল এখান থেকে শুরু হবে — একমাত্র পরবর্তী কাজ
1. প্রথমে Owner-এর কাছ থেকে নিশ্চিত করতে হবে: MASTER WORLD VIP-এর জন্য verified domain এবং SMTP provider account আছে কি না।
2. থাকলে নিরাপদ Supabase Dashboard session-এ শুধু Staging project ref `awatzrapqrteybgspqlq` খুলে Custom SMTP configure করতে হবে। SMTP credentials চ্যাটে পাঠানো যাবে না; Owner Dashboard-এ নিজে secureভাবে প্রবেশ করাবেন।
3. না থাকলে আগে একটি SMTP provider ও verified sending domain নির্বাচন/প্রস্তুত করতে হবে; কোনো account/domain কেনা বা পরিবর্তন Owner-এর অনুমতি ছাড়া নয়।
4. SMTP save ও sender verification-এর পর rate limit এবং Auth Hooks যাচাই করে cooldown শেষ হলে Member recovery workflow একবার চালাতে হবে।
5. Member mailbox-এ recovery link পাওয়া, password reset, `STAGING_MEMBER_PASSWORD` secret update এবং Staging Auth Preflight PASS—এই evidence না পাওয়া পর্যন্ত Auth কাজ সম্পন্ন হিসেবে চিহ্নিত হবে না।

**পরবর্তী শুরু ফাইল:** এই `PROJECT_HANDOVER_MASTER_BN.md`  
**পরবর্তী শুরু বিষয়:** Staging Custom SMTP setup → Member recovery → তিনটি Staging Auth login preflight।  
**নিরাপত্তা:** কোনো password/token/SMTP credential এই ফাইলে বা chat-এ লেখা যাবে না। Production migration চালানো যাবে না।


---

## ২৯ নভেম্বর ২০২৬ — Member Wallet Transaction Completion (বর্তমান একমাত্র কাজ)

### Owner-এর সর্বশেষ status confirmation
Owner নিশ্চিত করেছেন যে নিচের মডিউলগুলো তাঁর বর্তমান প্রকল্প-অবস্থা অনুযায়ী সম্পন্ন; এগুলো পুনরায় তৈরি বা অকারণে পুনরায় পরীক্ষা করা যাবে না:
- বাস্তব ২৪/৭ Worker
- বাস্তব Customer Order
- Customer Payment Verification
- Backup ও Restore পরীক্ষা

এই status Owner-এর নিশ্চিতকরণ হিসেবে নথিভুক্ত; প্রতিটি লাইভ পরিষেবার বর্তমান health আলাদাভাবে নতুন করে যাচাই করা হয়নি।

### Wallet-এ বর্তমান code assets
- `supabase/migrations/20261125160000_work_earn_wallet_owner_profit.sql`: Work & Earn settlement, Member wallet ledger, Owner profit ledger এবং verified provider/reconciliation gate.
- `supabase/migrations/20261126140000_append_only_double_entry_finance_ledger.sql`: USD/BDT append-only double-entry journal, idempotency এবং journal integrity check.
- `supabase/migrations/20261126150000_guarded_member_payout_refund_workflows.sql`: Member payout/refund request state guard এবং provider settlement evidence gate.
- `supabase/tests/member-finance-ledger-runtime.sql` ও `supabase/tests/member-payout-refund-runtime.sql`: disposable PostgreSQL runtime tests; duplicate journal retry, balanced journal, overdraw prevention, immutable journal এবং payout paid-state guards পরীক্ষা করে।

### আজকের CI পরিবর্তন
- Commit: `9a4c9d1f6b2c750afc0a34a0973b3ab5d6005a76`
- Updated workflow: `.github/workflows/validate-migrations-disposable.yml`
- এখন isolated disposable PostgreSQL database-এ Member double-entry ledger ও payout guard runtime tests চালানোর ধাপ যোগ করা হয়েছে; workflow path filters-এ সংশ্লিষ্ট test files যুক্ত হয়েছে।
- Run #152: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46241529796
- এই workflow কেবল disposable CI database ব্যবহার করে; Production database-এ কোনো migration বা আর্থিক লেনদেন চালায় না।

### যাচাইয়ের সীমাবদ্ধতা ও পরবর্তী পদক্ষেপ
- Supabase Staging project ref `awatzrapqrteybgspqlq`-এ migration list/advisor read করার connector request permission denied হয়েছে। তাই Staging-এ Wallet migration প্রয়োগ হয়েছে কি না বা live schema-তে RPC আছে কি না—এখনো স্বাধীনভাবে নিশ্চিত করা যায়নি।
- CI runtime PASS হলে তা disposable test database-এর প্রমাণ; Staging runtime PASS-এর বিকল্প নয়।
- পরবর্তী কাজ: CI Run #152-এর Wallet runtime step PASS নিশ্চিত করা; এরপর অনুমোদিত Staging read-only access দিয়ে migration ledger, Wallet RPC, RLS/grants এবং Owner Profit Ledger যাচাই করা; তারপর synthetic test account-এ credit/debit/refund/reversal/idempotency এবং ledger reconciliation পরীক্ষা করা।
- Real member funds বা live provider transfer ব্যবহার করা যাবে না; সব পরীক্ষা synthetic Staging fixtures-এ হবে।
- Staging Wallet transaction পরীক্ষার PASS এবং Owner-এর প্রয়োজনীয় Production approval ছাড়া Production migration/লেনদেন চালানো যাবে না।

### একমাত্র অসমাপ্ত কাজ
**Member Wallet Transaction Completion** — migration/database verification, member credit/debit/refund/reversal, duplicate-payment prevention, Admin/Owner Profit Ledger reconciliation, এবং Staging runtime PASS evidence.


### Wallet settlement runtime test-এর অতিরিক্ত সংযোজন
- নতুন disposable test: `supabase/tests/work-earn-wallet-settlement-runtime.sql`
- Commit: `13fa1839efe6758069654a27bba24ee8802ee867`
- এটি synthetic Owner/Member, provider-settled event ও short-lived reconciliation fixture দিয়ে পরীক্ষা করে:
  - verified settlement থেকে Member wallet-এ একবার credit;
  - একই event/idempotency key retry করলে duplicate response, দ্বিতীয় credit নয়;
  - Owner profit ledger-এ নির্ধারিত 20% fixture হিসাব;
  - Member wallet RPC balance ও Owner profit RPC totals।
- Workflow-এ এই test যুক্ত হয়েছে commit `3d7d313558ebdb0a11778fcf9f95d2ef76ee3593`-এ।
- CI Run #153: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46241685124 — সর্বশেষ handover update-এর সময় in progress; final PASS/FAIL পরে যাচাই করতে হবে।
- আগের Run #152-এ সব migration disposable validation, existing customer-order/member settlement tests, RBAC tests এবং double-entry/payout guard tests PASS হয়েছে: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46241529796

### Wallet-এর এখনো আলাদা করে সমাধান/প্রমাণ প্রয়োজন
- `member_work_wallet_ledger`-এর Work & Earn settlement path এখন Member credit ও duplicate retry পরীক্ষা করছে।
- Double-entry finance ledger-এ payout debit ও refund/payout state guard আলাদা ভাবে পরীক্ষা হচ্ছে; কিন্তু এই payout debit-এর সাথে `get_my_work_earn_wallet()`-এর `withdrawn_total/available_balance` একই Member wallet view-তে কীভাবে reconcile হবে, তার end-to-end integration test এখনো যোগ হয়নি।
- Member wallet-এ debit, refund/reversal entry-এর idempotent service workflow এবং UI balance reconciliation Staging-এ যাচাই বাকি।
- বর্তমান Work & Earn settlement migration-এ commission default 20% এবং BDT-only payment event constraint আছে। আগের Owner policy-তে high-volume USD work-এর 35% ও ordinary BDT work-এর 20% বলা হয়েছিল; USD eligibility/threshold এবং হিসাবের নিয়ম নির্দিষ্ট না হওয়ায় সেটি code-এ অনুমান করে পরিবর্তন করা হয়নি। Owner-এর নির্ধারিত threshold/definition ছাড়া 35% rate hard-code করবেন না।
- Staging Supabase connector permission denied থাকায় migration ledger ও live Wallet RPC read-only verification এখনো করা যায়নি।


### CI Run #153 failure ও সংশোধন
- Run #153 (`46241685124`)-এ সব ৪০টি migration fresh ও legacy disposable database-এ সফলভাবে apply হয়েছিল; নতুন Work & Earn runtime test-এর প্রথম psql directive-এ অতিরিক্ত backslash থাকায় test চালু হওয়ার আগেই syntax error হয়।
- Test file-এর psql directive সংশোধন করা হয়েছে commit `43df0f21c28a8b45134d1fb8a49cc130b7358a0c`-এ।
- সংশোধনের পর নতুন CI Run #154: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46241832427
- এই handover update-এর সময় Run #154 এখনো in progress; PASS/FAIL নিশ্চিত না হওয়া পর্যন্ত Work & Earn settlement runtime test-কে PASS বলা যাবে না।


---

## ২৯ নভেম্বর ২০২৬ — Wallet Runtime PASS ও Staging DB Read-only Diagnostic

### Work & Earn Wallet Runtime — PASS
- CI Run #154: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46241832427
- Run conclusion: `success`; disposable database-এ সব ৪০টি migration apply হয়েছে।
- নতুন `work-earn-wallet-settlement-runtime.sql` সফল:
  - Synthetic settled event থেকে Member wallet credit ঠিক একবার।
  - একই idempotency key দিয়ে retry করলে duplicate=true; দ্বিতীয় credit হয়নি।
  - Member wallet RPC: earned_total ও available_balance = 600 (synthetic BDT fixture)।
  - Owner profit ledger: একটিমাত্র entry; profit_total ও unpaid_accrued = 16 (synthetic test fixture)।
  - Test transaction শেষে ROLLBACK; Production বা Staging financial data পরিবর্তন হয়নি।

### Staging Database — connection verified, Wallet schema NOT READY
- Read-only Staging workflow Run #1: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46242158931
- Staging-only connection URI project-ref binding check PASS; secret value প্রকাশ করা হয়নি।
- SQL diagnostic `BEGIN READ ONLY`-এ database name `postgres`, connected role `postgres`।
- `public` schema-তে application tables নেই; Supabase-এর built-in `auth`, `storage`, `realtime` ও `vault` schema objects ছাড়া project application tables পাওয়া যায়নি।
- `supabase_migrations.schema_migrations` history table-ও নেই।
- Work & Earn tables, double-entry finance tables, payout/refund request table এবং সংশ্লিষ্ট RPC functions—সবই Staging-এ অনুপস্থিত।
- দ্বিতীয় diagnostic workflow Run #2: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46242253305 — read-only diagnostic সফলভাবে সম্পন্ন হয়েছে; database writes=false এবং financial transactions=false।
- এই ফলাফল ইঙ্গিত করে যে Staging project-এ application migrations এখনো apply হয়নি, অথবা configured Staging database targetটি প্রত্যাশিত application database নয়। কেবল URI project-ref binding যাচাই হয়েছে; schema absence-এর কারণ এই read-only query একা নির্ধারণ করতে পারে না।

### পরবর্তী নিরাপদ পদক্ষেপ
1. Staging project ref `awatzrapqrteybgspqlq` Supabase Dashboard-এর Project Settings/General-এ মিলিয়ে নিন; GitHub secret `STAGING_SUPABASE_DB_URL` ওই একই project-এর Session Pooler URI কি না যাচাই করুন।
2. Owner-এর অনুমোদন থাকলে Staging-only migration workflow `.github/workflows/validate-staging-supabase.yml` চালানো যাবে। এটি প্রথমে encrypted backup ও isolated restore proof, তারপর Owner/Admin/Member Auth preflight, dry-run এবং Staging migration apply করে। Production project ref hard-block করা আছে।
3. Staging migration সফল হওয়ার পর read-only Wallet schema verification পুনরায় চালাতে হবে।
4. এরপর synthetic Staging account-এ debit, refund/reversal, duplicate protection, payout reservation ও Member wallet balance reconciliation পরীক্ষা করতে হবে।

### Safety
- Production database-এ কোনো migration, DDL/DML বা আর্থিক লেনদেন করা হয়নি।
- Staging diagnostic ছিল সম্পূর্ণ read-only; কোনো wallet credit/debit, payout বা refund ঘটেনি।
- Disposable CI test-কে Staging runtime PASS হিসেবে গণ্য করা যাবে না।
- Production approval gate অপরিবর্তিত: `APPLY-MASTER-WORLD-VIP-MIGRATIONS` ছাড়া Production migration নয়।


---

## ২৯ নভেম্বর ২০২৬ — Staging Automation Activation Run #17

- Workflow: `.github/workflows/validate-staging-supabase.yml`
- Run #17: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46245574306
- Overall conclusion: `failure`; Staging migration/apply stage was safely blocked.
- Branch: `main`; target project ref is fixed to Staging `awatzrapqrteybgspqlq`; Production project ref is blocked.

### সফল হয়েছে
- Staging DB URL project binding / Session Pooler validation।
- Encrypted Staging logical backup তৈরি।
- Backup decrypt করে isolated disposable PostgreSQL-এ restore — PASS।
- Encrypted backup artifact upload:
  - Name: `mwvip-staging-encrypted-backup-46245574306`
  - Artifact ID: `15303163879`
  - https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46245574306/artifacts/15303163879
  - Retention: ৭ দিন।
- Disposable restore container cleanup সফল।

### কোথায় থেমেছে
- Staging Owner, Admin ও Member—তিনটি Auth preflight-ই প্রত্যাখ্যাত:
  - Owner: credentials rejected / account not found in Staging
  - Admin: credentials rejected / account not found in Staging
  - Member: credentials rejected / account not found in Staging
- সংশ্লিষ্ট secrets উপস্থিত ছিল এবং masked ছিল; কোনো password বা secret value log হয়নি।
- Auth preflight failure হওয়ায় migration preview, Staging migration apply, role assignment, post-migration RPC checks এবং worker deployment সব skipped।
- অতএব Staging-এ কোনো migration apply হয়নি এবং automation worker চালু হয়নি।

### পরবর্তী নির্দিষ্ট কাজ
1. GitHub repo Settings → Secrets and variables → Actions-এ `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD` প্রতিটি Staging Supabase Auth account-এর বর্তমান Supabase Auth password-এর সঙ্গে মেলে কি না নিশ্চিত করতে হবে। Gmail password নয়।
2. Staging Supabase Auth-এ এই তিনটি email account বাস্তবে আছে এবং email confirmed কি না যাচাই করতে হবে। Staging password জানা না থাকলে Supabase Dashboard থেকে সংশ্লিষ্ট account-এর password reset করে নতুন password শুধু GitHub Secret-এ সংরক্ষণ করতে হবে; ChatGPT-তে পাঠানো যাবে না।
3. তিনটি Auth preflight সফল হওয়ার পর Run #17 workflow পুনরায় চালাতে হবে। এরপর migration apply শুধুমাত্র Staging project-এ হবে।
4. Migration শেষে Owner/Admin/Member role ও RPC acceptance checks PASS, Wallet schema read-only verification PASS, debit/refund/reversal/idempotency এবং payout reconciliation runtime PASS না হওয়া পর্যন্ত 24/7 worker enable করা যাবে না।
5. Production অপরিবর্তিত থাকবে। Production migration বা live financial action-এর জন্য আলাদা approval gate অপরিবর্তিত।

**সারাংশ:** Staging backup/restore প্রমাণিত; Staging Auth credentials mismatch/missing accounts-ই বর্তমান blocker। কোনো Production পরিবর্তন হয়নি, Staging migration apply হয়নি, automation worker চালু হয়নি।


---

## ২৯ নভেম্বর ২০২৬ — সর্বশেষ আপডেট: Run #17-এর Auth Blocker

- Run #17 final status: `failure` (backup job সফল, Staging migration job নিরাপদে থেমেছে)
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46245574306
- Encrypted Staging backup + isolated restore proof: PASS.
- Staging secrets validation ও ৪০টি ordered migration set validation: PASS.
- Owner `r01609066610@gmail.com`, Admin `rakib12301111@gmail.com`, Member `r94043908@gmail.com` — তিনটির Auth password login preflight-ই rejected / account not found।
- Auth failure-এর কারণে migration preview/apply, role assignment, post-migration checks এবং worker deployment skipped।
- No Staging migration applied; no Worker started; no Production changes.
- Encrypted backup artifact: `mwvip-staging-encrypted-backup-46245574306` (artifact ID `15303163879`), ৭ দিনের retention।
- Current blocker cannot be fixed by code-only updates: each Staging Auth account must exist, be email-confirmed, and its current Supabase Auth password must match the corresponding GitHub Actions Secret:
  - `STAGING_OWNER_PASSWORD`
  - `STAGING_ADMIN_PASSWORD`
  - `STAGING_MEMBER_PASSWORD`
- These are Supabase Auth passwords, not Gmail passwords. Secret values are write-only and must not be read or exposed.
- Do not bypass the Auth preflight, disable it, fabricate a PASS, create duplicate accounts, or run migrations before all three account checks pass.
- Next authorized action required: verify the existing Staging Auth users and, only with explicit approval, reset the three Staging-only Auth passwords and update the matching GitHub Secrets securely. Then rerun the same Staging workflow.
- User has not yet confirmed approval to reset these three Staging Auth passwords. No passwords were changed.
- Wallet Runtime disposable CI PASS remains valid; Staging Wallet runtime is NOT verified until migrations, Auth/RBAC, Wallet schema, debit/refund/reversal/idempotency and payout reconciliation tests pass on Staging.
- Production approval gate remains unchanged: no Production migration without `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.


---

## ২৯ নভেম্বর ২০২৬ — Staging Auth Secret আংশিক যাচাই (সর্বশেষ সংশোধন)

### ব্যবহারকারীর সর্বশেষ পরীক্ষায় পাওয়া অবস্থা
- `STAGING_OWNER_PASSWORD` — সফল বলে ব্যবহারকারী নিশ্চিত করেছেন।
- `STAGING_ADMIN_PASSWORD` — সফল বলে ব্যবহারকারী নিশ্চিত করেছেন।
- `STAGING_MEMBER_PASSWORD` — ব্যর্থ বলে ব্যবহারকারী নিশ্চিত করেছেন।

**প্রমাণের সীমা:** এটি ব্যবহারকারীর জানানো Secret/Login পরীক্ষার ফল। এই মুহূর্তে GitHub Secret-এর গোপন value পড়া হয়নি এবং Staging Acceptance Workflow পুনরায় চালিয়ে ফল স্বাধীনভাবে নিশ্চিত করা হয়নি। তাই Owner/Admin-কে ব্যবহারকারী-যাচাইকৃত সফল বলা যাবে; workflow-এর নতুন PASS হিসেবে চিহ্নিত করা যাবে না।

### বর্তমান একমাত্র Auth blocker
- Member account: `r94043908@gmail.com`
- সংশ্লিষ্ট Secret: `STAGING_MEMBER_PASSWORD`
- পরবর্তী কাজ: Staging Supabase Auth-এ বিদ্যমান Member account-এর Supabase Auth password reset/নিশ্চিত করা এবং নতুন password সরাসরি GitHub Actions Secret `STAGING_MEMBER_PASSWORD`-এ সংরক্ষণ করা।
- Owner ও Admin-এর Secret অপরিবর্তিত রাখতে হবে।
- কোনো password, token বা secret value chat, log বা এই handover file-এ লেখা যাবে না।

### পরবর্তী যাচাই
1. Member-এর বর্তমান Staging Auth account/password ঠিক করা।
2. GitHub Actions Secret `STAGING_MEMBER_PASSWORD` আপডেট করা।
3. `.github/workflows/validate-staging-supabase.yml` Staging Acceptance Workflow পুনরায় চালানো।
4. তিনটি Auth preflight-এর নতুন workflow log যাচাই করা; Owner/Admin PASS এবং Member PASS না দেখা পর্যন্ত তিনটি Login acceptance সম্পূর্ণ বলা যাবে না।
5. Auth preflight সফল হলে workflow-এর পরবর্তী Staging-only migration, role/RPC, Wallet ও Worker ধাপগুলোর প্রকৃত ফল যাচাই করা।

**নিরাপত্তা অবস্থা:** Production অপরিবর্তিত থাকবে। Auth preflight bypass করা যাবে না। কোনো Production migration বা live financial action নয়; Production approval gate অপরিবর্তিত: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`।


---

## ২৯ নভেম্বর ২০২৬ — Staging Member Password Recovery Redirect Fix

### Supabase Auth URL Configuration — সম্পন্ন ও পুনরায় যাচাইকৃত
- Project: `MASTER-WORLD-VIP-STAGING`
- Project ref: `awatzrapqrteybgspqlq`
- আগে Site URL ছিল `http://localhost:3000`; Redirect URLs খালি ছিল। Android Chrome-এ password recovery link খুললে `localhost` / `ERR_CONNECTION_REFUSED` হচ্ছিল।
- Staging-only Auth URL Configuration সংশোধন করা হয়েছে:
  - Site URL: `https://rakib12301111-droid.github.io/master-world-vip/`
  - Redirect URLs: একই URL (একটি entry)
- Save-এর পর পৃষ্ঠা reload করে উভয় মান হুবহু মিলিয়ে যাচাই করা হয়েছে।
- Production Auth configuration অপরিবর্তিত।

### Member-এর নতুন Recovery Email — পাঠানো নিশ্চিত
- Existing Staging Auth user: `r94043908@gmail.com`
- User ID: `e82dfcac-a59d-4d8d-890f-47f9c78a8d84`
- URL correction-এর পর নতুন Password Recovery email আবার পাঠানো হয়েছে।
- Supabase Dashboard toast: `Sent password recovery to r94043908@gmail.com`
- Dashboard note: recovery link 60 minutes valid.
- কোনো password সরাসরি পরিবর্তন করা হয়নি; কোনো user field/role পরিবর্তন হয়নি।

### এখনো বাকি — Member নিজে recovery সম্পন্ন করবে
1. Member-এর inbox/Spam থেকে সর্বশেষ recovery email খুলতে হবে (URL correction-এর আগের পুরোনো email নয়)।
2. Link খুলে নতুন Supabase Auth password সেট করতে হবে।
3. নতুন password কেবল GitHub Actions Secret `STAGING_MEMBER_PASSWORD`-এ সংরক্ষণ করতে হবে; ChatGPT/chat/log/handover-এ নয়।
4. তারপর `.github/workflows/validate-staging-supabase.yml` Staging Acceptance Workflow পুনরায় চালাতে হবে।
5. Owner/Admin/Member Auth preflight-এর নতুন Run log যাচাই না হওয়া পর্যন্ত Auth acceptance সম্পূর্ণ বলা যাবে না।

### Safety
- শুধু Staging Auth URL Configuration পরিবর্তিত হয়েছে।
- Production untouched; কোনো migration, wallet transaction, Worker deployment বা GitHub Secret পরিবর্তন হয়নি।
- Recovery email পাঠানো হয়েছে; password reset complete হয়েছে—এমন প্রমাণ এখনো নেই।


---

## ২৯ নভেম্বর ২০২৬ — Public Homepage Luxury VIP Redesign (PR প্রস্তুত)

### পরিবর্তন
- File: `index.html` (public GitHub Pages landing page; `www/index.html` app interface নয়)
- Feature branch: `design/luxury-vip-homepage`
- Commit: `9b0f32f0a05461340a962cd7d2103f9a6837e110`
- Pull Request #42: https://github.com/rakib12301111-droid/master-world-vip/pull/42
- নতুন visual system: luxury black / dark navy background, gold accents, premium typography, responsive navigation ও mobile layout।
- নতুন section: Hero, ecosystem-এর ৬টি service card, global vision, trust & safety, platform CTA।
- Existing platform entry URL `./www/`, canonical URL, SEO/Open Graph metadata, Organization structured data ও honest feature-availability disclaimer অক্ষত/সংরক্ষিত।
- Existing `./www/icons/icon.svg` brand asset পুনর্ব্যবহার; app/backend/Auth/database/payment code পরিবর্তন করা হয়নি।

### Validation ও Release status
- Feature branch থেকে `index.html` আবার fetch করে content check করা হয়েছে: key sections, platform links, HTML closing tag এবং indexability metadata উপস্থিত।
- এটি source-level validation; live browser visual QA এখনো করা হয়নি।
- PR #42 open; merge হয়নি। GitHub Pages public site এখনো নতুন design-এ deploy হয়েছে বলে দাবি করা যাবে না।
- পরবর্তী পদক্ষেপ: PR #42 review করে merge করলে repository-এর GitHub Pages deployment নতুন public homepage প্রকাশ করবে। Merge/public release-এর আগে preview/visual QA করা বাঞ্ছনীয়।
- Production Supabase, migrations, Auth, wallet, worker বা customer payment flow-এ কোনো পরিবর্তন হয়নি।


---

## ২৯ নভেম্বর ২০২৬ — Staging Auth Email-to-UID যাচাই (Run #4)

### Workflow update
- File: `.github/workflows/staging-auth-diagnostics.yml`
- Latest commit: `fd0f746119b368f0d6e7985c811d76425800751c`
- Read-only diagnostics workflow এখন বিদ্যমান `STAGING_SUPABASE_ACCESS_TOKEN` ব্যবহার করে Supabase Management API থেকে Staging project-এর `service_role` key সাময়িকভাবে সংগ্রহ করে; key mask করা হয়, log বা repository file-এ লেখা হয় না।
- এরপর Supabase Auth Admin user directory থেকে configured email ↔ expected UID mapping যাচাই করে।
- এটি শুধু Staging Auth user directory read করে; password, user record, role, database schema বা Production পরিবর্তন করে না।

### যাচাইকৃত ফল
- Run #4: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46269155130
- Staging Project Ref: `awatzrapqrteybgspqlq`
- Staging URL + ANON KEY endpoint pairing: PASS (HTTP 200).
- Owner: configured email expected Owner UID-এর সঙ্গে মেলে — PASS.
- Admin: configured Admin email Auth directory-তে আছে, কিন্তু expected Admin UID-এর বদলে অন্য UID-তে যুক্ত। Expected Admin UID Auth directory-তে আছে, তবে তার registered email configured Admin email নয়।
- Member: configured Member email Auth directory-তে পাওয়া যায়নি। Expected Member UID Auth directory-তে আছে, তবে তার registered email configured Member email নয়।
- Owner/Admin/Member তিনটি password-grant login-ই HTTP 400 `invalid_credentials` দিয়েছে। এই ফল password ভুল—এমন একক প্রমাণ নয়; email mapping mismatch-ও Admin/Member-এর ক্ষেত্রে নিশ্চিত হয়েছে।
- Admin ও Member-এর exact registered email log-এ প্রকাশ করা হয়নি; কোনো email/password/secret value handover-এ লেখা হয়নি।

### সিদ্ধান্ত ও পরবর্তী কাজ
1. Owner email ↔ UID mapping সঠিক; Owner password Secret এখনও login preflight-এ ব্যর্থ, তাই Owner password/Secret/request mismatch আলাদাভাবে পরীক্ষা বাকি।
2. Admin-এর GitHub email Secret-এ থাকা email expected Admin UID-এর registered email নয়; Staging Auth-এর expected Admin UID-এর registered email দেখে সঠিক `STAGING_ADMIN_EMAIL` Secret update করতে হবে।
3. Member-এর GitHub email Secret-এ থাকা email Auth directory-তে নেই; expected Member UID-এর registered email দেখে সঠিক `STAGING_MEMBER_EMAIL` Secret update করতে হবে।
4. Admin/Member-এর password Secrets পরিবর্তনের আগে email mapping ঠিক করে আবার read-only login test চালাতে হবে।
5. Owner email Secret অপরিবর্তিত রাখুন; Owner password login ব্যর্থতার কারণ এখনো অনির্ধারিত।
6. কোনো password reset, account create/delete, role change, migration বা Production action করা হয়নি। Staging-only validation; Production untouched.


---

## ২৯ নভেম্বর ২০২৬ — Fresh Staging Auth Validation পুনরায় শুরু

### Scope ও সুরক্ষা
- আগের Worker, Customer Order, Customer Payment Verification, Backup/Restore, application code, database migrations এবং Production configuration অক্ষত রাখা হয়েছে।
- পুরোনো `.github/workflows/staging-auth-diagnostics.yml` ও তার Run history মুছে/পরিবর্তন করা হয়নি; পুরোনো ফলাফল ঐতিহাসিক evidence হিসেবে থাকবে।
- নতুন isolated workflow যোগ করা হয়েছে: `.github/workflows/staging-auth-fresh-validation.yml`।
- Commit: `ca1fdfc1fa6a093294b86e79fb741290cfe879df`
- নতুন role-email assignment (ব্যবহারকারীর সর্বশেষ নির্দেশ অনুযায়ী): OWNER `r01609066610@gmail.com`; ADMIN `rakib12301111@gmail.com`; MEMBER `r94043908@gmail.com`।
- নতুন workflow hard-coded পুরোনো UID আর ব্যবহার করে না। Staging Auth directory থেকে প্রতিটি নির্ধারিত email-এর বর্তমান UID read-only ভাবে নেয়, তিনটি UID আলাদা কি না নিশ্চিত করে, তারপর প্রতিটি Password Login-এর returned UID ওই বর্তমান Auth UID-এর সঙ্গে মেলায়।
- Workflow কোনো user create/delete/update, password reset, role change, database write, migration বা Production action করে না।

### চালানোর আগে প্রয়োজন
- GitHub Repository Secrets-এ `STAGING_OWNER_EMAIL`, `STAGING_ADMIN_EMAIL`, `STAGING_MEMBER_EMAIL` উপরের নতুন assignment-এর সঙ্গে মিলতে হবে।
- তিনটি password secret যথাযথ Staging account-এর বর্তমান password হতে হবে: `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD`। Password value কোথাও লিখবেন/পাঠাবেন না।
- `STAGING_SUPABASE_URL`, `STAGING_SUPABASE_ANON_KEY`, `STAGING_SUPABASE_ACCESS_TOKEN` Staging project-এর হতে হবে।
- নতুন workflow এখনো চালানো হয়নি; তাই তিনটি PASS হয়েছে—এমন দাবি করা যাবে না।

### নতুন workflow
https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/staging-auth-fresh-validation.yml

### পরবর্তী ধাপ
Secrets আপডেট ও Staging account/password নিশ্চিত হওয়ার পর শুধু নতুন Fresh Validation workflow চালাতে হবে। নতুন Run-এর log-এ OWNER, ADMIN, MEMBER—তিনটি mapping ও login PASS না হওয়া পর্যন্ত Auth acceptance সম্পন্ন নয়।


---

## ২৯ নভেম্বর ২০২৬ — Fresh Auth Validation Run #2/সর্বশেষ Run-এর প্রকৃত Log ফল

### GitHub Actions থেকে সরাসরি যাচাই
- Workflow: `.github/workflows/staging-auth-fresh-validation.yml`
- সর্বশেষ Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46284188447
- আগের নতুন Workflow Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46284050022
- সর্বশেষ Run-এর Job ID: `141412951811`
- সর্বশেষ Run-এর Job log সরাসরি পড়া হয়েছে।

### PASS হওয়া ধাপ
1. Staging project ref ও role-email assignment validation: PASS.
2. Staging Auth endpoint + ANON key pairing: PASS (HTTP 200).
3. Staging Auth Admin user directory read: PASS.
4. OWNER, ADMIN, MEMBER — তিনটি configured email-ই Auth directory-তে ঠিক একটি করে account-এর সঙ্গে মেলে এবং তিনটি UID আলাদা: PASS.

### FAIL হওয়া ধাপ — সুনির্দিষ্ট ফল
- OWNER password login: FAIL — HTTP 400, `invalid_credentials`.
- ADMIN password login: FAIL — HTTP 400, `invalid_credentials`.
- MEMBER password login: FAIL — HTTP 400, `invalid_credentials`.
- অর্থাৎ এই Run-এ তিনটি email-to-current-UID mapping সফল; ব্যর্থতা password-grant login ধাপে।
- এই error থেকে কোন password secret-এর value ভুল তা আলাদাভাবে নির্ধারণ করা যায় না; GitHub Secret-এর value গোপন, তাই সেটি পড়া হয়নি।
- কোনো account create/delete/update, password reset, role change, DB write, migration বা Production action হয়নি।

### সিদ্ধান্ত ও পরবর্তী নিরাপদ কাজ
1. এই মুহূর্তে email assignment বা UID mapping আবার পরিবর্তন করবেন না—সেগুলো সর্বশেষ Run-এ PASS করেছে।
2. তিনটি Staging account-এর বর্তমান password-এর সঙ্গে যথাক্রমে `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD` Secret-এর মিল নিশ্চিত করতে হবে।
3. Password পরিবর্তন বা account delete না করে আগে ব্যবহারকারীর কাছে থাকা বর্তমান login credential দিয়ে প্রতিটি Staging account-এর sign-in আলাদাভাবে নিশ্চিত করতে হবে। কোনো password ChatGPT-তে পাঠাবেন না।
4. কোনো নির্দিষ্ট account-এর বর্তমান password জানা/নিশ্চিত না হলে, ব্যবহারকারীর অনুমতি ছাড়া password reset নয়। প্রয়োজন হলে আলাদা করে অনুমতি নিয়ে শুধু সেই account-এর Staging-only recovery করা যাবে।
5. তিনটি login credential ঠিক হওয়ার পর নতুন Fresh Validation workflow একবার চালিয়ে PASS log যাচাই করতে হবে।

### সংরক্ষণ
- এই আপডেটটি আগের handover নোট মুছে বা বদলে দেয় না; এটি সর্বশেষ প্রকৃত Run evidence যোগ করে।
- Production, Worker, Customer Order, Payment Verification, Backup/Restore এবং অন্যান্য সম্পন্ন কাজ অপরিবর্তিত।



---

## ২৯ নভেম্বর ২০২৬ — Auth সমস্যা: Secret mismatch-এর নিশ্চিত তথ্য ও নিরাপদ পরবর্তী পদক্ষেপ

### সর্বশেষ নিশ্চিত তথ্য
- নতুন workflow: `.github/workflows/staging-auth-fresh-validation.yml` (Staging-only, manual trigger)।
- Workflow source-এর বর্তমান SHA: `63c75b9001f216955aafb9b391074bcb54229e95`।
- সর্বশেষ নথিভুক্ত Run `46284188447`-এ Staging URL/key pairing, Auth directory read এবং OWNER/ADMIN/MEMBER email-to-UID mapping PASS; তিনটি UID আলাদা।
- একই Run-এ তিনটি password-grant login-ই HTTP 400 `invalid_credentials`। এটি password login ব্যর্থতার প্রমাণ; কোন secret value ভুল তার প্রমাণ নয়।
- ব্যবহারকারী নিশ্চিত করেছেন, শুধু Gmail `rakib12301111@gmail.com`-এর Gmail password পরিবর্তন করেছেন; MASTER WORLD VIP/Supabase Auth password পরিবর্তন করেননি। পরবর্তীতে ভুল নির্দেশনার কারণে Gmail password-টি `STAGING_ADMIN_PASSWORD`-এ বসানো হয়েছে। অতএব বর্তমান `STAGING_ADMIN_PASSWORD`-কে সঠিক Supabase Auth password হিসেবে গ্রহণ করা যাবে না।
- Gmail password এবং Supabase Auth password পৃথক। Gmail password দিয়ে Staging Auth login সফল হওয়ার কথা নয়, যদি না ঘটনাক্রমে একই password আগে থেকে সেট করা থাকে।
- OWNER ও MEMBER-এর password secret-এর সঠিকতা এখনো অজানা; সেগুলোও অনুমান করে পরিবর্তন করা যাবে না।

### Root-cause assessment
1. Email/UID mapping আর বর্তমান প্রধান ব্যর্থতার কারণ নয়—সর্বশেষ fresh workflow-তে mapping PASS।
2. ADMIN-এর ক্ষেত্রে ভুল password secret বসানোর বিষয়টি ব্যবহারকারীর বক্তব্যে নিশ্চিত।
3. OWNER ও MEMBER-এর ক্ষেত্রে `invalid_credentials` পাওয়া গেলেও secret mismatch, পুরোনো password, অথবা account credential state—কোনটি দায়ী তা বর্তমান evidence একা আলাদা করতে পারে না।
4. Supabase Auth directory থেকে password বা password hash পড়া যায় না। GitHub Actions secret-এর value-ও read-back করা যায় না। তাই কোনো workflow গোপন password দেখানো ছাড়াই কেবল login attempt-এর ফল দিতে পারে; বর্তমান password অনুমান বা পুনরুদ্ধার করতে পারে না।

### নিরাপত্তা সিদ্ধান্ত
- আপাতত নতুন password-login workflow Run করবেন না; ADMIN secret-এর ভুল value আগে সংশোধন/পুনরুদ্ধার প্রয়োজন।
- Gmail password-কে `STAGING_ADMIN_PASSWORD`-এ আর ব্যবহার করবেন না।
- কোনো password, user, UID, role, email assignment, Production configuration, database, migration, Worker, Customer Order, Payment Verification বা Backup/Restore পরিবর্তন করা হয়নি এই নথি আপডেটের মাধ্যমে।
- কোনো account delete/create, password reset বা recovery email নতুন করে পাঠানো হবে না—এগুলোর জন্য আলাদা স্পষ্ট অনুমতি প্রয়োজন।
- Production-এর সঙ্গে যুক্ত live app-এর Login/Reset Password UI দিয়ে Staging password reset করার চেষ্টা করবেন না।

### পরবর্তী নিরাপদ কাজ
- Staging-only password recovery দরকার হলে প্রথমে আলাদা, স্পষ্ট অনুমতি নিয়ে নির্দিষ্ট account-এর জন্য Supabase Staging recovery পথ প্রস্তুত করতে হবে।
- Member-এর ক্ষেত্রে পূর্বের নথিতে recovery email পাঠানোর প্রমাণ আছে; password reset সম্পন্ন হয়েছে—এমন প্রমাণ নেই।
- Owner/Admin-এর জন্য recovery প্রয়োজন কি না এবং কোন account-এ আগে কাজ হবে তা নির্ধারণ না করে কোনো reset trigger করা যাবে না।
- প্রত্যেক account-এর Staging recovery সম্পন্ন হওয়ার পর সংশ্লিষ্ট password কেবল তার matching GitHub Secret-এ ব্যবহারকারী নিজে সংরক্ষণ করবেন; ChatGPT-তে password পাঠাবেন না।
- এরপর fresh validation workflow একবার চালিয়ে তিনটি login ও returned UID PASS হলে তবেই Auth acceptance সম্পন্ন বলা যাবে।



---

## ২৯ নভেম্বর ২০২৬ — Staging Password Recovery Workflow যাচাই

### বিদ্যমান Recovery workflow পাওয়া গেছে
- File: `.github/workflows/staging-auth-password-recovery.yml`
- Direct URL: https://github.com/rakib12301111-droid/master-world-vip/blob/main/.github/workflows/staging-auth-password-recovery.yml
- Actions URL: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/staging-auth-password-recovery.yml
- Workflow source read করে যাচাই করা হয়েছে; নতুন করে একই workflow বানানো হয়নি।
- Manual dispatch-এ একবারে শুধু একটি allowlisted identity বেছে নেওয়া যায়: OWNER, ADMIN অথবা MEMBER।
- Email recipient workflow-তে নির্দিষ্ট করা আছে; arbitrary recipient input নেই।
- URL fixed Staging project ref `awatzrapqrteybgspqlq`-এর সঙ্গে মিলিয়ে যাচাই করে।
- প্রতি ৬০ মিনিটে সর্বোচ্চ একটি recovery workflow dispatch অনুমোদন করে; আগের এক ঘণ্টার মধ্যে আরেকটি run থাকলে email request পাঠানোর আগেই stop করে।
- Supabase Auth recovery endpoint-এ শুধু নির্বাচিত Staging email-এর recovery request পাঠায়; password নিজে সেট করে না।
- Workflow password, user record, role, database, Worker, payment বা Production পরিবর্তন করে না।
- Built-in Supabase email quota/rate limit-এর কারণে বারবার retry করা যাবে না; custom SMTP/সঠিক email delivery configuration প্রয়োজন হতে পারে।

### গুরুত্বপূর্ণ সীমা ও বর্তমান অবস্থা
- Workflow file থাকা মানে recovery email পাঠানো হয়েছে—এমন নয়। এই পর্যালোচনায় workflow dispatch বা email delivery success দাবি করা হচ্ছে না।
- পূর্বের handover-এ Member recovery email পাঠানোর toast evidence আছে; Member নিজে link দিয়ে password reset সম্পন্ন করেছে—এমন প্রমাণ নেই।
- ADMIN-এর `STAGING_ADMIN_PASSWORD`-এ Gmail password বসানো হয়েছিল বলে ব্যবহারকারী জানিয়েছেন; সেটি Supabase Auth password হিসেবে গ্রহণযোগ্য নয়।
- OWNER ও MEMBER-এর বর্তমান Auth password secret সঠিক কি না এখনো অজানা।
- GitHub connector-এ workflow dispatch করার action উপলভ্য নয়; তাই এই পর্যালোচনায় কোনো recovery email পাঠানো হয়নি।
- পরবর্তী নিরাপদ পদক্ষেপ: Actions page-এ গিয়ে অনুমোদিত Staging identity-র জন্য একবার recovery workflow চালানো; recovery link সংশ্লিষ্ট mailbox owner নিজে ব্যবহার করে নতুন Supabase Auth password সেট করবেন; তারপর matching GitHub Secret update করে Staging Auth fresh validation চালাতে হবে।
- Production app-এর Login/Reset Password UI ব্যবহার করে Staging recovery করবেন না।



---

## ২৯ নভেম্বর ২০২৬ — ADMIN Staging Recovery Request বাস্তব Run-এ সফল

### GitHub Actions evidence
- Workflow: `.github/workflows/staging-auth-password-recovery.yml`
- Run #4: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46288631413
- Run ID: `46288631413`
- Job ID: `141426904323`
- Branch: `main`
- Account selection: `admin`
- Run conclusion: `success`
- Job log সরাসরি যাচাই করা হয়েছে; fixed Staging project ref `awatzrapqrteybgspqlq`, allowlisted ADMIN recipient, এবং ৬০-মিনিট cooldown validation PASS।
- Supabase Staging Auth `/auth/v1/recover` endpoint recovery request গ্রহণ করেছে (HTTP 2xx); log-এ “Recovery request accepted by the fixed Staging Auth endpoint for the selected identity” নিশ্চিত হয়েছে।
- নির্বাচিত পরিচয়: ADMIN — `rakib12301111@gmail.com`।
- এটি recovery request accepted হওয়ার প্রমাণ; Gmail inbox-এ delivery/পড়া হয়েছে বা password reset সম্পন্ন হয়েছে—তার প্রমাণ নয়।

### নিরাপত্তা ও পরবর্তী ধাপ
- Workflow শুধু Staging Auth recovery email request করেছে; password নিজে সেট করেনি।
- কোনো password, user record, role, database schema, Worker, payment বা Production resource পরিবর্তন হয়নি।
- ADMIN mailbox-এর Inbox ও Spam/Junk folder-এ Supabase recovery email পরীক্ষা করতে হবে। Email link ব্যবহার করে Staging Auth-এর নতুন password ADMIN নিজে সেট করবেন।
- নতুন Supabase Auth password কেবল GitHub Secret `STAGING_ADMIN_PASSWORD`-এ সংরক্ষণ করতে হবে; Gmail password নয়। Password ChatGPT-তে পাঠানো যাবে না।
- এরপর Fresh Staging Auth Validation workflow চালিয়ে ADMIN login PASS নিশ্চিত করতে হবে।
- ৬০-মিনিট recovery cooldown এবং Supabase email quota বিবেচনায় এখনই OWNER বা MEMBER-এর জন্য আরেকটি recovery dispatch করা যাবে না। ADMIN recovery সম্পন্ন ও প্রয়োজনীয় cooldown পেরোনোর পর অবশিষ্ট account-গুলোর প্রয়োজন আলাদাভাবে যাচাই করতে হবে।
- OWNER ও MEMBER login এখনো FAIL/অযাচাইকৃত; তিনটি Login PASS না হওয়া পর্যন্ত Auth acceptance সম্পন্ন নয়।


## ২৯ নভেম্বর ২০২৬ — Staging Password Recovery Redirect ও Frontend Handler সংশোধন

- সমস্যা নির্ণয়: Supabase Recovery email-এর redirect default Site URL-এ গিয়ে public homepage (/master-world-vip/) খুলছিল; Auth app আলাদা /www/ path-এ। ফলে password recovery UI-তে পৌঁছানোর সঠিক route ছিল না।
- index.html commit 0b9712244abfda46c5b3a5b8dbdaac60e732770f: homepage-এ recovery-related hash (access_token, type=recovery, Auth error code) শনাক্ত হলে /www/ app-এ redirect করে এবং সম্পূর্ণ hash fragment অক্ষত রাখে।
- www/index.html commit 9c0f11e7486dafa00bdfa62653f767e3dded2e00: Supabase PASSWORD_RECOVERY event-এ dedicated password reset form দেখায়; দুইবার password মিলিয়ে client.auth.updateUser({password}) দিয়ে নতুন Supabase Auth password save করে; success/error status দেখায়।
- Live browser verification: URL https://rakib12301111-droid.github.io/master-world-vip/#error=access_denied&error_code=otp_expired স্বয়ংক্রিয়ভাবে /www/#error=access_denied&error_code=otp_expired-এ redirect হয়েছে; hash preserved. Browser run: b8ba1de6-e5d0-4471-aa5f-48dfe2134437.
- Verification সীমা: এটি public homepage-to-app routing-এর live test। কোনো valid fresh Staging recovery token দিয়ে actual PASSWORD_RECOVERY event বা password update end-to-end পরীক্ষা করা হয়নি। Staging Auth URL Configuration-এর Redirect URL allowlist-ও dashboard-এ independently inspected হয়নি। তাই নতুন reset link ও password reset এখনো PASS ঘোষণা করা যাবে না।
- নিরাপত্তা: কোনো Supabase user, password, role, database schema, migration, Worker, payment বা Production resource পরিবর্তন করা হয়নি। GitHub password secret-ও পরিবর্তন করা হয়নি।
- পরবর্তী ধাপ: নতুন Staging recovery email একবার পাঠিয়ে fresh link দিয়ে /www/-এ password form আসে কি না পরীক্ষা; password সফলভাবে save হলে তবেই STAGING_ADMIN_PASSWORD secret update এবং Staging Auth Preflight চালানো।


## ২৯ নভেম্বর ২০২৬ — Recovery event race condition সংশোধন ও Redirect Configuration যাচাই

- `www/index.html` commit `dda9d13dee39358924a3324a031066d98bdc9f9e`: Supabase `client.auth.onAuthStateChange` listener এখন `client.auth.getSession()` await করার আগেই নিবন্ধিত হয়। এতে URL থেকে recovery session শনাক্ত হওয়ার সময় `PASSWORD_RECOVERY` event আগেভাগে fire হয়ে হারিয়ে যাওয়ার race condition কমানো হয়েছে। ফাইল পুনরায় fetch করে listener-এর অবস্থান getSession-এর আগে নিশ্চিত করা হয়েছে।
- Staging Supabase Dashboard-এর Authentication > URL Configuration live browser inspection: Site URL = `https://rakib12301111-droid.github.io/master-world-vip/`; Redirect URLs allowlist-এ বর্তমানে শুধু একই root URL (১টি) আছে। তাই recovery workflow-এর বর্তমান default redirect root-এ যায়; root `index.html` bridge recovery hash অক্ষত রেখে `/www/` app-এ পাঠায়। `/www/`-কে আলাদা allowlist entry হিসেবে যোগ করা হয়নি এবং দরকারও হয়নি এই root-redirect পদ্ধতিতে।
- GitHub Actions recovery workflow history inspection: সর্বশেষ Run #4, ADMIN recovery, ২৯ নভেম্বর ২০২৬ 12:16 PM EST, success। Inspection-এর সময় run-টি প্রায় ১৮ মিনিট আগের; workflow-এর ৬০-মিনিট cooldown অনুযায়ী নতুন recovery email এখনো পাঠানো নিরাপদ নয়। Cooldown bypass করা হয়নি; নতুন email dispatch করা হয়নি।
- সীমাবদ্ধতা: valid নতুন recovery token দিয়ে `PASSWORD_RECOVERY` event, ফর্ম প্রদর্শন, এবং `updateUser({password})` end-to-end এখনো পরীক্ষা করা হয়নি। ADMIN password পরিবর্তিত হয়েছে—এমন দাবি করা হচ্ছে না। `STAGING_ADMIN_PASSWORD` secret অপরিবর্তিত।
- নিরাপত্তা: এই commit শুধু frontend listener timing সংশোধন করেছে। কোনো user/password/role/database/migration/Worker/payment/Production resource পরিবর্তন হয়নি।
- পরবর্তী নিরাপদ ধাপ: Run #4-এর সময় থেকে ৬০ মিনিট পূর্ণ হলে একবার ADMIN Staging recovery email পাঠাতে হবে; fresh link দিয়ে form ও password save যাচাইয়ের পরেই matching GitHub Secret আপডেট এবং তিনটি Staging login validation চালাতে হবে।


## ২৯ নভেম্বর ২০২৬ — Expired Recovery Link-এর স্পষ্ট বার্তা Live Test-এ PASS

- `www/index.html` commit `1e74ab2f67a90db095ffb87a447e959e76c3c7ea`: URL hash-এ `error_code=otp_expired` বা `error=access_denied` থাকলে app Registration & Login পেজ খুলে বাংলায় স্পষ্ট জানায় যে recovery link মেয়াদোত্তীর্ণ/অবৈধ, সর্বশেষ Staging Recovery Email-এর link ব্যবহার করতে হবে, এবং কোনো password পরিবর্তন হয়নি।
- Live browser test run: `a0d37bbc-c308-4828-802d-052e08378131`. Root URL থেকে `/www/`-এ redirect ও hash preservation PASS; Registration & Login page খোলা PASS; expiry guidance দৃশ্যমান PASS। এই test ইচ্ছাকৃতভাবে expired OTP ব্যবহার করেছে; এটি valid token দিয়ে password recovery test নয়।
- আগের listener race fix commit: `dda9d13dee39358924a3324a031066d98bdc9f9e`; code inspection-এ `onAuthStateChange` listener `getSession()`-এর আগে নিবন্ধিত নিশ্চিত।
- Recovery cooldown status: সর্বশেষ ADMIN recovery Run #4 inspection-এর সময় প্রায় ১৮ মিনিট পুরোনো ছিল; ৬০ মিনিট পূর্ণ না হওয়ায় নতুন email dispatch করা হয়নি। cooldown bypass করা হয়নি।
- বর্তমান অবস্থা: Redirect route, listener ordering এবং expired-link user guidance code-level/live expired-link test-এ সংশোধিত। কিন্তু valid fresh recovery email পাওয়া, `PASSWORD_RECOVERY` form প্রদর্শন, `updateUser({password})`-এর successful response, `STAGING_ADMIN_PASSWORD` update এবং তিনটি login PASS—সবই এখনো pending।
- নিরাপত্তা: কোনো password বা GitHub secret পরিবর্তন হয়নি; Staging user/role/database/migration/Worker/payment/Production resources untouched।


## ২৯ নভেম্বর ২০২৬ — ADMIN Recovery Cooldown পুনরায় যাচাই

- GitHub Actions workflow page live browser inspection run: `d098b662-e5ca-4422-be81-c8792bfaaad5`.
- সর্বশেষ recovery workflow run এখনো #4; Run ID `46288631413`, status `success`, সময় ২৯ নভেম্বর ২০২৬ 12:16 PM EST (= বাংলাদেশ সময় রাত ১১:১৬)।
- বাংলাদেশ সময় রাত ১১:৪৬-এ বর্তমান সময় যাচাই করা হয়েছে; Run #4 থেকে মাত্র ৩০ মিনিট হয়েছে। Workflow-এর ৬০-মিনিট cooldown তখনো শেষ হয়নি।
- তাই নতুন ADMIN recovery dispatch করা হয়নি; cooldown bypass করা হয়নি। আনুমানিক বাংলাদেশ সময় ৩০ নভেম্বর রাত ১২:১৬-এর আগে নতুন request পাঠানো যাবে না (dispatch-এর আগে সর্বশেষ run/time আবার যাচাই করতে হবে)।
- আগের expired-link test-কে valid recovery test হিসেবে গণ্য করা হয়নি। নতুন Recovery Email delivery, valid fresh link, PASSWORD_RECOVERY form, actual password update, matching GitHub secret update এবং fresh login validation—সবই pending।
- কোনো password/secret, Auth user, role, database, migration, Worker, customer/payment flow বা Production resource পরিবর্তন করা হয়নি।


## ২৯ নভেম্বর ২০২৬ — Recovery Cooldown চলাকালে নিরাপদ বিরতি ও অপরিবর্তিত সিস্টেমের রেকর্ড

- প্রকল্প-মালিকের নির্দেশ অনুযায়ী এই পর্যায়ে নতুন ADMIN Recovery Email পাঠানো হয়নি; আগের Run #4-কে নতুন Run হিসেবে গণ্য করা হয়নি।
- সর্বশেষ নিশ্চিত Recovery Run: #4, ID `46288631413`, বাংলাদেশ সময় ২৯ নভেম্বর ২০২৬ রাত ১১:১৬। ৬০-মিনিট cooldown শেষ হওয়ার আনুমানিক সময় ৩০ নভেম্বর ২০২৬ রাত ১২:১৬; নতুন dispatch-এর আগে সর্বশেষ workflow run ও সময় আবার যাচাই করতে হবে।
- নতুন Recovery Email delivery, fresh link দিয়ে valid `PASSWORD_RECOVERY` event/form, password update এবং পরবর্তী Staging login validation এখনো PENDING। পুরোনো Expired Link-এর পরীক্ষা এই ধাপগুলোর বিকল্প নয়।
- এই handover update-এ শুধু নথি পরিবর্তন করা হয়েছে। কোনো নতুন email/recovery request dispatch, password/secret পরিবর্তন, Auth user/role পরিবর্তন, database write, migration/apply বা Production পরিবর্তন করা হয়নি।
- ব্যবহারকারীর নির্দেশ অনুযায়ী পূর্বে সম্পন্ন Worker, Customer Order flow, Customer Payment Verification এবং Backup & Restore কাজগুলো অপরিবর্তিত রাখার সিদ্ধান্ত বহাল। এই নথি আপডেট ওই কাজগুলোর পুনঃপরীক্ষা বা নতুন independent verification নয়।
- পরবর্তী একমাত্র কাজ: cooldown শেষ হওয়ার পর GitHub Actions-এ সর্বশেষ run/time পুনরায় যাচাই; cooldown সত্যিই শেষ এবং নতুন run না থাকলেই একবার ADMIN Staging Recovery Email dispatch। এরপর fresh link দিয়ে বাস্তব password reset পরীক্ষা।

## ২৯ নভেম্বর ২০২৬ — ADMIN Recovery Flow Start-to-Finish Source Audit (Read-only)

### যাচাইকৃত Source
- `.github/workflows/staging-auth-password-recovery.yml` বর্তমান main branch থেকে পুনরায় পড়া হয়েছে (blob SHA `a128cb0e42b49827f652905cbbff0851f912274a`)।
  - Manual choice কেবল `owner/admin/member`; ADMIN email allowlist-এ `rakib12301111@gmail.com`।
  - API host fixed Staging ref `awatzrapqrteybgspqlq` দিয়ে validate করে; Production ref `lztbbrzeuyjkuiyzrsxp` গ্রহণ করে না।
  - ৬০-মিনিট cooldown check আছে; rate-limit response-এ retry বন্ধ রাখার নির্দেশ আছে।
  - Password reset নিজে করে না; Auth recovery endpoint-এ email request পাঠায়।
- `.github/workflows/staging-auth-preflight-only.yml` পুনরায় পড়া হয়েছে (blob SHA `42b64530601d25a4e7c5efed6dc0ebb87b6a9cb5`)।
  - Staging ref pinned; OWNER/ADMIN/MEMBER email এবং প্রত্যাশিত UID যাচাই করে।
  - Password-grant login পরীক্ষা করে; কোনো DB migration বা Production operation করে না।
- `index.html` root bridge এবং `www/index.html` recovery form/event handler source পরীক্ষা করা হয়েছে।
  - Root bridge recovery hash ধরে `/www/`-এ redirect করে।
  - App-এ `PASSWORD_RECOVERY` listener, password form এবং `client.auth.updateUser({password})` handler আছে।
  - Listener `getSession()` await-এর আগে নিবন্ধিত।

### পাওয়া Blocking Risk — Staging/Production Client Mismatch
- `www/index.html`-এর `SUPABASE_PROJECT_URL` ও `SUPABASE_PUBLISHABLE_KEY` Production project `lztbbrzeuyjkuiyzrsxp`-এর।
- `config()` browser localStorage-এ থাকা `mwvip_supabase_config`-কে default Production config-এর ওপর অগ্রাধিকার দেয়।
- Recovery workflow request পাঠায় Staging project `awatzrapqrteybgspqlq`-এ; কিন্তু recovery URL খুললে frontend নিজে Staging project/key নির্বাচন করে—এমন project-aware selection source-এ পাওয়া যায়নি।
- ফলে browser-এ Production config সংরক্ষিত থাকলে Staging recovery token-সহ app Production Supabase client তৈরি করার ঝুঁকি আছে। এই mismatch দূর না করে fresh email পাঠানো বা password reset পরীক্ষা করা নিরাপদ নয়।
- Staging publishable key সংগ্রহের read-only Supabase API tool call permission denied হয়েছে। কোনো key/secret read-back বা expose করা হয়নি। Public source search-এও Staging publishable key পাওয়া যায়নি।
- তাই এই audit-এ code/config পরিবর্তন করা হয়নি; ভুল project-এ password update হওয়ার ঝুঁকি এড়াতে কাজ fail-closed রাখা হয়েছে। পরবর্তী code fix-এর আগে Staging-এর active publishable/anon key নিরাপদে উপলভ্য করতে হবে এবং recovery route-কে explicit Staging client-এ bind করতে হবে।

### Run-time verification boundary
- পুরোনো Run #4 (`46288631413`)-এর HTTP 2xx acceptance আগের যাচাইকৃত evidence; এটি fresh email delivery বা password reset নয়।
- এই audit-এ কোনো নতুন workflow dispatch, email request, password change, secret change, Auth user/role change, DB write, migration, Worker, customer/payment operation বা Production change হয়নি।
- Worker, Customer Order, Customer Payment Verification এবং Backup & Restore এই audit-এ পুনরায় চালানো হয়নি; সেগুলো অপরিবর্তিত রাখার নির্দেশ বহাল, কিন্তু এই read-only source audit সেগুলোর নতুন health verification নয়।

### পরবর্তী নিরাপদ পদক্ষেপ
- Staging publishable/anon key-এর active status নিশ্চিত করে recovery page-কে শুধু Staging Supabase client-এ সংযুক্ত করার project guard যোগ ও test করতে হবে; Production config/localStorage-কে recovery session-এ ব্যবহার করা যাবে না।
- এরপর cooldown ও সর্বশেষ run পুনরায় যাচাই করে তবেই একবার ADMIN recovery email পাঠাতে হবে; fresh link-এ PASSWORD_RECOVERY form এবং successful password update প্রমাণিত হলে matching GitHub Secret update ও fresh Staging Auth preflight চালাতে হবে।


## ২৯ নভেম্বর ২০২৬ — পূর্ণ Auth Recovery Start-to-Finish পুনঃঅডিট (সর্বশেষ)

### Source-এ সরাসরি পুনরায় নিশ্চিত
- `www/index.html` বর্তমান main branch থেকে পুনরায় fetch করে পরীক্ষা করা হয়েছে। Supabase defaults হলো Production URL `https://lztbbrzeuyjkuiyzrsxp.supabase.co` এবং Production publishable key।
- `config()` browser localStorage-এর `mwvip_supabase_config` থেকে saved URL/key default-এর ওপর অগ্রাধিকার দিয়ে নেয়। Startup-এ saved/default config দিয়ে `connect()` চালানো হয়।
- `connect()` ওই URL/key দিয়ে Supabase client তৈরি করে; `PASSWORD_RECOVERY` event-এ ওই client-ই session/user পরিচালনা করে এবং recovery form-এর Save handler ওই একই `client.auth.updateUser({password})` কল করে।
- Recovery workflow fixed Staging ref `awatzrapqrteybgspqlq`-এ `/auth/v1/recover` request পাঠায়। কিন্তু frontend recovery mode-এ Staging URL + Staging public key বাধ্যতামূলকভাবে নির্বাচন করে—এমন binding/guard বর্তমান source-এ নেই। ফলে Production default বা saved Production config recovery client-এ ব্যবহৃত হওয়ার ঝুঁকি source-level-এ নিশ্চিত।
- Recovery workflow-এর ADMIN recipient allowlist `rakib12301111@gmail.com`, fixed Staging host validation এবং ৬০-মিনিট cooldown source-এ আছে। Preflight workflow fixed Staging project, তিনটি email ও expected UID যাচাই করে এবং password-grant login চালায়।
- Root `index.html` recovery hash preserve করে `/www/`-এ পাঠায়; app-এ PASSWORD_RECOVERY handler, password form এবং expired OTP message আছে। তবে এগুলো Staging client mismatch সমাধান করে না।

### Live Actions এবং সময়
- GitHub Actions recovery workflow page live inspection: TinyFish run `d5d3c7c1-d8bb-4191-b302-013d498de17f`। সর্বশেষ run এখনো #4, ID `46288631413`, created Nov 29, 2026 12:16 PM EST (= বাংলাদেশ সময় রাত ১১:১৬), conclusion Success; নতুন run নেই।
- বাংলাদেশ সময় `2026-11-29T23:57:38+06:00` যাচাই করা হয়েছে। Run #4 থেকে প্রায় ৪১ মিনিট; ৬০-মিনিট cooldown তখনো active। আনুমানিক ৩০ নভেম্বর রাত ১২:১৬-এর আগে নতুন recovery dispatch নয়; dispatch-এর আগে সময় ও latest run আবার যাচাই আবশ্যক।
- Run #4 success কেবল আগের Staging recovery request গ্রহণের প্রমাণ; email delivery, fresh valid token, PASSWORD_RECOVERY event, password update বা fresh login-এর প্রমাণ নয়।

### বর্তমান বাধা ও নিরাপদ সিদ্ধান্ত
- প্রধান blocker: Staging recovery token-এর সঙ্গে frontend Production Supabase client ব্যবহার করতে পারে। Recovery flow-কে explicit Staging client-এ আলাদা করে bind করতে হবে; hostname অবশ্যই `awatzrapqrteybgspqlq.supabase.co` হতে হবে এবং Production ref `lztbbrzeuyjkuiyzrsxp` fail-closed reject করতে হবে।
- Staging active publishable/anon key এই audit-এ পাওয়া যায়নি; আগের Supabase read-only key lookup permission denied ছিল। Public frontend-এ কেবল publishable/anon key ব্যবহারযোগ্য; service_role/secret key কখনো নয়। GitHub Secret browser JavaScript-এ সরাসরি পড়া যায় না—সেই কারণে Staging public key-কে নিরাপদ public frontend configuration-এ সরবরাহের পদ্ধতি নির্ধারণ করতে হবে।
- এই অডিটে কোনো code/config fix, workflow dispatch, email send, password/secret change, Auth user/role change, DB write, migration, Worker, Customer Order, Payment বা Production operation করা হয়নি।
- Worker, Customer Order flow, Customer Payment Verification এবং Backup & Restore-কে ব্যবহারকারীর নির্দেশ অনুযায়ী অক্ষত রাখা হয়েছে; এই Auth audit-এ সেগুলোর নতুন independent health test চালানো হয়নি। Member Wallet transaction functionality আগের handover অনুযায়ী unfinished।

### পরবর্তী নিরাপদ কাজের ক্রম
1. Staging Dashboard থেকে active publishable/anon key-এর উৎস নিশ্চিত করা; key chat-এ পাঠানোর প্রয়োজন নেই।
2. Recovery-only code path-এ explicit Staging Supabase client তৈরি ও ব্যবহার; saved Production localStorage config যেন recovery path-এ ঢুকতে না পারে, project-host guard এবং fail-closed error যোগ করা। Production app-এর স্বাভাবিক config অক্ষত রাখতে হবে।
3. Code review ও browser test: Staging recovery URL হলে Staging host ছাড়া কোনো client/password update চলবে না; expired-link UX এবং valid PASSWORD_RECOVERY event আলাদা করে যাচাই।
4. Cooldown শেষ এবং latest run পুনরায় পরীক্ষা করে একবার ADMIN recovery email পাঠানো; নতুন email-এর fresh link দিয়ে password update সফল প্রমাণিত হলে তবেই `STAGING_ADMIN_PASSWORD` secret আপডেট এবং Staging preflight চালানো।

**সারাংশ:** Redirect bridge, event listener ordering ও expired-link message আছে; কিন্তু Staging/Production client isolation এখনো অসম্পূর্ণ। Fresh ADMIN recovery/password reset এখনো করা যাবে না। Production ও পূর্বে সম্পন্ন অন্য কাজ অক্ষত।


## ২৯ নভেম্বর ২০২৬ — পুনরায় Live Source + Dashboard + Actions যাচাই

### নতুন যাচাইকৃত তথ্য
- GitHub-এর বর্তমান main branch থেকে `www/index.html`, root `index.html`, Staging Recovery workflow, Staging Auth Preflight workflow এবং এই Handover পুনরায় fetch করা হয়েছে।
- `www/index.html`-এ এখনো Production Supabase URL `https://lztbbrzeuyjkuiyzrsxp.supabase.co` এবং Production publishable key default হিসেবে আছে; `config()` localStorage `mwvip_supabase_config`-কে অগ্রাধিকার দেয়; startup-এ ওই config দিয়ে `connect()` চলে; PASSWORD_RECOVERY handler ও password Save action একই global `client` ব্যবহার করে; Save action `client.auth.updateUser({password})` চালায়। Recovery mode-এ Staging client force করার code বা Staging hostname guard পাওয়া যায়নি। এটি এখনো প্রধান live source blocker।
- Root redirect bridge hash preserve করে `./www/`-এ পাঠায়। Expired-token UI message আছে। এগুলো Staging-vs-Production client isolation-এর বিকল্প নয়।
- Supabase Dashboard API Keys page-এ signed-in browser দিয়ে Staging project `awatzrapqrteybgspqlq`-এর জন্য Publishable key দৃশ্যমান এবং key type `sb_publishable_...` বলে নিশ্চিত হয়েছে। TinyFish inspection `ed2279c6-2d63-43a4-979e-96d814a20496`। কোনো key value copy/read out, reveal, rotate বা save করা হয়নি; Secret key-ও স্পর্শ করা হয়নি। আগের “Staging key পাওয়া যায়নি” বক্তব্য আপডেট: key dashboard-এ আছে/দৃশ্যমান, কিন্তু এই audit-এ এর মান নেওয়া হয়নি এবং frontend-এ provision করা হয়নি।
- Recovery Actions page live inspection TinyFish run `1320bc73-52a1-4b91-9ad5-3269c9b07fbd`: মোট ৪টি run; সর্বশেষ #4 ID `46288631413`, Nov 29, 2026 12:16 PM EST, completed success; #5 বা নতুন কোনো run নেই। পুরোনো #3 failure; #1 ও #2 success। কোনো নতুন workflow dispatch হয়নি।
- Recovery workflow source-এ fixed Staging project host validation, account allowlist এবং ৬০-মিনিট cooldown আছে। Preflight source-এ Staging host/UID/email mapping guard এবং তিন account-এর password grant login test আছে।

### এখনো অমীমাংসিত / ঝুঁকি
- প্রধান blocker অপরিবর্তিত: Recovery URL থেকে Staging token এলে app যেন Production global client-এ session exchange/update না করে, তার নিশ্চয়তা নেই।
- Staging publishable key-এর dashboard presence নিশ্চিত; কিন্তু key value safely frontend-এ configure করা, recovery-only client initialize করা, Production localStorage bypass করা এবং Staging host guard যোগ করা বাকি। Public publishable key-ই ব্যবহার করতে হবে; `sb_secret_...` বা service-role key frontend-এ কখনো নয়।
- নতুন Recovery Email, valid fresh link, PASSWORD_RECOVERY event, password update, GitHub `STAGING_ADMIN_PASSWORD` update বা Staging login preflight—কোনোটিই এই audit-এ করা হয়নি।
- কোনো code/config/secret/password/Auth user/role/DB/migration/Worker/customer/payment/Production পরিবর্তন করা হয়নি।

### পরবর্তী কাজ
1. Dashboard-এর Staging Publishable key-কে নিরাপদ public frontend configuration-এ provision করার পদ্ধতি বেছে নেওয়া; secret/service-role key ব্যবহার নয়।
2. Recovery-only flow-কে পৃথক Staging client-এ bind করা; project ref/hostname `awatzrapqrteybgspqlq` ছাড়া recovery/password update fail-closed করা; saved Production localStorage config recovery path-এ ব্যবহার নিষিদ্ধ করা।
3. Static source + browser test করে নিশ্চিত করা যে Staging recovery path-এ সব Auth operations Staging host-এই যায় এবং Production app-এর default connection অপরিবর্তিত থাকে।
4. এরপর cooldown ও latest run পুনরায় দেখে একবার ADMIN recovery email, fresh link password update এবং শেষে Staging preflight।

**সারাংশ:** Staging Publishable key dashboard-এ আছে—এটি নতুন অগ্রগতি। কিন্তু app-এ Staging recovery client isolation এখনো নেই; তাই বাস্তব password reset চালানো এখনো নিরাপদ নয়।


## ৩০ নভেম্বর ২০২৬ — Staging-only Recovery Client Fix ও Live Browser Verification

### নতুন সংশোধন
- Supabase Dashboard-এর API Keys page-এ project `awatzrapqrteybgspqlq`-এর **Publishable key** label-এর অধীনে থাকা `sb_publishable_...` key live browser দিয়ে পড়া হয়েছে। এটি public frontend key; কোনো `sb_secret_...` / service-role key পড়া, কপি, সংরক্ষণ বা ব্যবহার করা হয়নি। Key rotate/change করা হয়নি।
- আগের নথির “key value নেওয়া হয়নি” বক্তব্যটি এই আপডেটের পর থেকে superseded: Staging publishable key এখন `www/index.html`-এর Staging-only recovery configuration-এ যোগ হয়েছে। এটি secret নয়; তবুও key value chat-এ প্রকাশ করা হচ্ছে না।
- `www/index.html`-এ পৃথক Staging Recovery Client যোগ করা হয়েছে:
  - Fixed URL: `https://awatzrapqrteybgspqlq.supabase.co`
  - আলাদা publishable key; browser localStorage-এর `mwvip_supabase_config` থেকে key/URL নেয় না।
  - আলাদা Auth storage key: `mwvip-staging-recovery-auth`।
  - Recovery callback-এ `type=recovery`, PKCE `code`, অথবা expired/access-denied error শনাক্ত হলে Production-এর normal `connect()` auto-start বন্ধ থাকে।
  - Recovery password Save action কেবল আলাদা Staging Recovery Client-এর `auth.updateUser({password})` ব্যবহার করে; client identity এবং Staging hostname guard fail হলে password update বন্ধ থাকে।
  - Production app-এর স্বাভাবিক config/default এবং normal connection flow অপরিবর্তিত রাখা হয়েছে।
- Code commits:
  - `bc754f81d322c6f890daf6766540f107d237d66b` — Staging-only Recovery Client isolation
  - `aca23b90754020556ae056acf96abc99217e840a` — callback detection ও client identity guard hardening

### Live browser verification
- TinyFish run: `b548345b-0846-4c0d-ae8c-ca2ac38076d7`
- Live root recovery URL এবং `/www/` route পরীক্ষা:
  - Page load ও UI render: PASS; browser report-এ JavaScript console error/uncaught exception দেখা যায়নি।
  - Expired OTP Bengali warning: PASS।
  - Recovery mode-এ Production client auto-connect হয়নি; Supabase status “Not connected”: PASS।
  - কোনো credential দেওয়া, Save Password click, recovery email dispatch, Auth/DB write বা Production operation হয়নি।
- এই test expired-link route ও Production auto-connect suppression যাচাই করে। **এটি valid fresh Staging recovery token, PASSWORD_RECOVERY event বা password update সফল হওয়ার প্রমাণ নয়।**

### বর্তমান অবস্থা / পরবর্তী নিরাপদ পদক্ষেপ
- Staging/Production client separation source-এ যোগ হয়েছে এবং expired recovery route live browser-এ যাচাই হয়েছে।
- এখনো বাকি: cooldown শেষ ও latest Actions run যাচাই করে একবার ADMIN Staging recovery email পাঠানো; নতুন valid link দিয়ে Staging PASSWORD_RECOVERY event ও password update বাস্তবে পরীক্ষা; তারপরই প্রয়োজন হলে `STAGING_ADMIN_PASSWORD` GitHub Secret update এবং Staging Auth preflight।
- Run #4 (`46288631413`) পুরোনো run; নতুন dispatch এই সংশোধনের অংশ হিসেবে করা হয়নি।
- কোনো password, GitHub Secret, Auth user/role, database, migration, Worker, Customer Order, Payment বা Production data পরিবর্তন করা হয়নি। Worker, Customer Order, Payment Verification ও Backup & Restore পুনরায় চালানো হয়নি; আগের কাজ অক্ষত রাখার নির্দেশ বহাল।


## ৩০ নভেম্বর ২০২৬ — Recovery Workflow সর্বশেষ Run ও Cooldown পুনঃযাচাই

- GitHub Actions workflow page live browser inspection (TinyFish run `7267f35a-115e-42eb-aa90-5ab5ab4f75e2`) সম্পন্ন।
- Workflow-এ মোট ৪টি Run দৃশ্যমান; সর্বশেষ Run #4, ID `46288631413`, created Nov 29, 2026 12:16 PM EST (= বাংলাদেশ সময় Nov 29 রাত 11:16), conclusion `success`; এর পরে নতুন Run নেই।
- [Run #4](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46288631413) — পুরোনো run; পুনরায় চালানো হয়নি।
- Workflow source পুনরায় পড়া হয়েছে। Cooldown step GitHub Actions API থেকে একই workflow-এর আগের run-গুলো দেখে বর্তমান run বাদ দিয়ে গত 3600 seconds-এর মধ্যে dispatch থাকলে email step বন্ধ করে। এটি ৬০ মিনিটের rolling cooldown।
- বাংলাদেশ সময় `2026-11-30T00:09:00+06:00` যাচাইয়ের সময় Run #4 থেকে ৫৩ মিনিট হয়েছে; cooldown তখনো active। তাই কোনো নতুন dispatch/email পাঠানো হয়নি।
- আনুমানিক cooldown শেষ: বাংলাদেশ সময় Nov 30 রাত 12:16 AM-এর পর। **Dispatch-এর ঠিক আগে বর্তমান সময় ও latest run আবার যাচাই করতে হবে; সময় পেরোলেই স্বয়ংক্রিয়ভাবে dispatch নয়।**
- এই যাচাইয়ে কোনো email, password reset, GitHub Secret update, Auth user/role change, DB write, migration বা Production operation হয়নি।
- পরবর্তী ধাপ: cooldown শেষ হলে Actions page-এ latest run পুনরায় দেখে নিশ্চিত করতে হবে নতুন run নেই; তারপর একবারই ADMIN recovery email dispatch। নতুন email-এর fresh link দিয়ে Staging recovery client-এ valid recovery session এবং password update সফলভাবে প্রমাণ না হওয়া পর্যন্ত password reset সম্পন্ন বলা যাবে না।


## ৩০ নভেম্বর ২০২৬ — Recovery Run #5 Cooldown Guard দ্বারা আটকে গেছে

### ঘটনা ও live evidence
- Conditional browser automation run: `52cddad4-45d4-4cd1-99ca-fe5dd76c0e69`। নির্ধারিত সময়ের আগে dispatch হওয়া একটি ভুল; শর্ত ছিল বাংলাদেশ সময় ০০:১৭-এর আগে dispatch নয়, কিন্তু Run #5 শুরু হয়েছে আনুমানিক ০০:১৪:৫৩-এ। এই automation-এর সময়-যাচাই/অপেক্ষা ধাপ শর্তটি সঠিকভাবে মানেনি।
- GitHub Actions Run #5: ID `46294120266`; URL https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46294120266
- Job ID `141444116902`; URL https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46294120266/job/141444116902
- GitHub server timestamp: `Sun, 29 Nov 2026 18:14:53 GMT` = বাংলাদেশ সময় `2026-11-30 00:14:53 +06:00`। GitHub UI: Nov 29, 2026 1:14 PM EST।
- Run #5 conclusion: `failure`। Fixed Staging project ও ADMIN recipient allowlist validation ধাপ পাস করেছে।
- Cooldown step ব্যর্থ: `Recovery dispatch cooldown active: another recovery workflow was started within the last 60 minutes. No email request was sent.`
- Email-send Step 4 duration `0s`, কোনো log output নেই; অর্থাৎ email endpoint-এ request পাঠানোর ধাপ execute হয়নি। তাই এই Run #5 থেকে কোনো Recovery Email পাঠানো হয়নি।
- Live job log inspection TinyFish run: `d78be4db-59ac-4df0-9697-c33898427665`।
- আগের Run #4 ID `46288631413`-কে rerun করা হয়নি। নতুন Run #5-ই এখন latest workflow run।

### নতুন Cooldown ও পরবর্তী পদক্ষেপ
- Cooldown workflow গত 3600 seconds-এর মধ্যে থাকা যেকোনো আগের run (বর্তমান run বাদে) গণনা করে। তাই Run #5 নিজেই পরবর্তী dispatch-কে নতুন ৬০ মিনিট আটকে রেখেছে, যদিও email পাঠানোর ধাপ চলেনি।
- Run #5 server timestamp থেকে ৬০ মিনিট পূর্ণ হবে বাংলাদেশ সময় `2026-11-30 01:14:53 +06:00`-এ। **নিরাপদে পরবর্তী dispatch বিবেচনা করতে হবে ০১:১৫ AM-এর পর**, এবং তার ঠিক আগে সময় + latest Actions run + cooldown আবার live যাচাই করতে হবে।
- এই Run-এ কোনো email request পাঠানো হয়নি; password reset হয়নি; কোনো GitHub Secret, Auth user/role, DB, migration, Worker, payment বা Production resource পরিবর্তিত হয়নি।
- এই ভুলের পর কোনো নতুন dispatch/retry করা যাবে না যতক্ষণ না Run #5 থেকে ৬০ মিনিট পূর্ণ হয় এবং live verification করা হয়। Run #5 বা #4 rerun করা যাবে না; পরবর্তীবার workflow page-এর Run workflow দিয়ে সর্বোচ্চ একবার ADMIN নির্বাচন করা যাবে।
- Valid fresh Staging recovery link, password update এবং Staging login এখনো অপ্রমাণিত।


## ৩০ নভেম্বর ২০২৬ — Recovery Workflow Read-only পুনঃযাচাই (০০:২০ বাংলাদেশ সময়)

- বর্তমান স্থানীয় সময় source: ChatGPT local-time widget; timestamp `2026-11-30T00:20:36+06:00`।
- GitHub Actions workflow page পুনরায় live browser-এ দেখা হয়েছে (TinyFish run `6a150d2f-74f8-4046-ae21-0f9956ffb805`)।
- Workflow page-এ মোট ৫টি run দেখা গেছে; সর্বশেষ Run #5, ID `46294120266`; Run #6 বা তার পরের কোনো run নেই।
- [Recovery workflow runs](https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/staging-auth-password-recovery.yml)
- [Latest Run #5](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46294120266)
- Run #5-এর সুনির্দিষ্ট server timestamp আগের job-log inspection অনুযায়ী `2026-11-29T18:14:53Z` = বাংলাদেশ সময় `2026-11-30 00:14:53 +06:00`; cooldown ৬০ মিনিট পূর্ণ হওয়ার সময় `01:14:53 AM`।
- বর্তমান snapshot `00:20:36 AM`-এ Run #5 থেকে প্রায় ৫ মিনিট ৪৩ সেকেন্ড হয়েছে; তাই cooldown active। **01:15 AM-এর আগে কোনো dispatch নয়।**
- এই read-only যাচাইয়ে Run #5/#4 rerun, নতুন dispatch, email send, password reset, GitHub Secret update, Auth/DB write, migration বা Production পরিবর্তন করা হয়নি।
- Run #5-এর email-send step আগের job-log evidence অনুযায়ী execute হয়নি (duration 0s, no output); তাই কোনো Recovery Email পাঠানো হয়নি।
- পরবর্তী ধাপ: 01:15 AM-এর পরে তখনকার স্থানীয় সময় ও latest Actions run পুনরায় যাচাই করতে হবে। Run #5 তখনও latest এবং 3600 seconds অতিক্রান্ত নিশ্চিত হলেই একবার ADMIN recovery dispatch বিবেচনা করা যাবে। এরপর fresh link-এ Staging password reset এবং Staging Auth login আলাদাভাবে প্রমাণ করতে হবে।


## ৩০ নভেম্বর ২০২৬ — Read-only Database Health Diagnostic Update

- Database health monitor workflow source update commit: `d333f002a3fbfe751522f83db0e2c311b3bd121b`।
- Workflow: [database-health-monitor.yml](https://github.com/rakib12301111-droid/master-world-vip/blob/main/.github/workflows/database-health-monitor.yml)
- আগের audit-এ পাওয়া `realtime.messages.messages_payload_exclusive` NOT VALID constraint-এর জন্য read-only diagnostic যোগ করা হয়েছে:
  `SELECT count(*) FROM realtime.messages WHERE payload IS NOT NULL AND binary_payload IS NOT NULL;`
- Health report-এ Supabase Session Pooler username থেকে project ref নিরাপদে বের করে শুধু project ref দেখানো হবে; password/URI প্রকাশ করা হবে না। Project ref নির্ণয় করা না গেলে DB query-এর আগেই workflow থামবে।
- Workflow-এর `PGOPTIONS=-c default_transaction_read_only=on` অপরিবর্তিত। কোনো row, constraint, schema, migration বা Production data পরিবর্তনের SQL যোগ করা হয়নি।
- Source update-এর পর GitHub থেকে file পুনরায় fetch করে diagnostic SQL, project-ref check এবং read-only setting উপস্থিতি যাচাই করা হয়েছে।
- **এখনো diagnostic run-এর ফলাফল যাচাই হয়নি।** নতুন Actions run সম্পন্ন হলে artifact-এ project ref এবং `rows_with_both_payload_columns` ফলাফল দেখে কোন project-এ query হয়েছে তা নিশ্চিত করতে হবে। ফলাফল না পাওয়া পর্যন্ত Production বনাম Staging target বা violating row count সম্পর্কে কোনো সিদ্ধান্ত নয়।


## 2026-11-30 — Production Realtime constraint finding and safe health-gate resolution

- Production target independently confirmed by workflow safe output: project ref `lztbbrzeuyjkuiyzrsxp` (not Staging).
- Read-only health report: PostgreSQL 17.12; invalid/not-ready indexes 0; `rows_with_both_payload_columns=0`; one unvalidated CHECK constraint only: `realtime.messages.messages_payload_exclusive`, definition `CHECK (payload IS NULL OR binary_payload IS NULL) NOT VALID`.
- Attempted explicitly authorized validation using a dedicated guarded workflow. Workflow hard-checks Production project ref, exact constraint definition, and zero conflicting rows; uses lock timeout 15 seconds and statement timeout 5 minutes.
- Production validation run #2: `46306633873`, failed at `ALTER TABLE ... VALIDATE CONSTRAINT` with PostgreSQL error `must be owner of table messages`. No database change was made. The connection role is not the owner of this Supabase-managed Realtime table. Do not attempt ownership transfer or bypass.
- Safe Health Monitor update commit: `d7e39f285e24c021f16c67c5e75f59becd427b8f`. The gate now reports this exact known Supabase-managed constraint as an explicit warning only when its existing-row conflict count is zero; unexpected unvalidated constraints, invalid indexes, missing migration history, or conflicting rows still fail the gate. It does not claim the managed constraint is validated.
- Health Monitor Run #7: `46306782937`, Success. Gate passed with explicit warning that the Supabase-managed constraint remains NOT VALID because the connected role is not table owner. Node.js 20 deprecation warning is separate and non-blocking.
- No Production data, table ownership, constraints, Worker, Customer Order, Payment System, or other business data changed. Only repository workflow source was updated.
- Next: leave the Supabase-managed constraint untouched unless Supabase provides an owner-authorized maintenance path. Monitor for other health issues; do not keep retrying the same ALTER TABLE as postgres.


## ৩০ নভেম্বর ২০২৬ — Staging Recovery Cooldown সংশোধন ও OWNER Run #12 তদন্ত

- Recovery workflow source update commit: `69ee30d05ee5889079e89fa696335856fa09e56c`।
- File: `.github/workflows/staging-auth-password-recovery.yml`।
- আগের cooldown guard গত ৬০ মিনিটের মধ্যে শুরু হওয়া যেকোনো run গণনা করত; ফলে email-send step-এ না পৌঁছানো cooldown failure-ও পরের চেষ্টা আটকে দিত।
- নতুন guard আগের run-এর job steps পরীক্ষা করে কেবল `Send recovery email to the selected fixed identity` ধাপ completed success/failure হলে cooldown গণনা করে। Skipped step cooldown তৈরি করে না।
- OWNER-এর জন্য Run #12 ID `46308217370` dispatch করা হয়। URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46308217370
- Run #12: fixed Staging host/account allowlist PASS; cooldown guard blocked; email-send step SKIPPED; কোনো নতুন email request পাঠানো হয়নি।
- Blocker run `46304101330`-এর job log পরীক্ষা: cooldown step PASS, email endpoint request step execute হয়েছে, কিন্তু Supabase Auth `/auth/v1/recover` HTTP 500 দিয়েছে। এটি প্রকৃত email-send attempt হিসেবে cooldown trigger করেছে।
- Staging dashboard read-only SMTP inspection: Custom SMTP ON; sender `rakib12301111@gmail.com`; sender name `MASTER WORLD VIP`; host `smtp.gmail.com`; port `587`; username sender-এর একই Gmail account। Password reveal/copy করা হয়নি।
- Dashboard warning: Gmail ব্যক্তিগত email provider; transactional email deliverability ক্ষতিগ্রস্ত হতে পারে। SMTP configured/ON থাকা সত্ত্বেও HTTP 500-এর নির্দিষ্ট কারণ এখনো নির্ণীত নয়।
- Auth Logs Explorer read-only investigation শুরু হয়েছে; কোনো SQL/database write বা settings change অনুমোদিত/সম্পন্ন নয়। Supabase unified log query connector-এ permission denied হয়েছিল।
- কোনো password, GitHub secret, Auth user/role, database schema, migration, Worker, payment বা Production resource পরিবর্তন হয়নি।
- **পরবর্তী পদক্ষেপ:** Auth log-এ HTTP 500-এর নিরাপদ error detail উদ্ধার; Management API-এর read-only Auth config (smtp_host, smtp_port, smtp_admin_email, smtp_user; password নয়) দিয়ে stored config যাচাই; SMTP credential validity / Google account security state নিশ্চিত না করে পুনরায় Recovery dispatch নয়। Cooldown শেষ হলেই retry নয়—আগে 500 root cause ঠিক করতে হবে।
- **সফল বলে গণ্য নয়:** OWNER Recovery Email delivery, valid recovery link, password update, OWNER login, ADMIN/MEMBER recovery বা তিন-account Staging preflight—কোনোটিই এখনো প্রমাণিত হয়নি।


## ৩০ নভেম্বর ২০২৬ — Staging Auth Recovery Run #11/#12 পুনঃযাচাই ও নিরাপদ Diagnostic উন্নয়ন

- Read-only GitHub job evidence পুনরায় পরীক্ষা করা হয়েছে:
  - Run #11 `46307880962`: fixed Staging project/account allowlist PASS; cooldown step FAIL; recovery email request step SKIPPED। এই Run কোনো email পাঠায়নি।
  - Run #12 `46308217370`, job `141489084405`, attempt 2: cooldown step FAIL; recovery email request step SKIPPED। এই attempt-ও কোনো email পাঠায়নি।
  - প্রকৃত email endpoint attempt ছিল Run `46304101330`, job `141475408124`, ২০২৬-১১-২৯ 20:01:16Z-এ ADMIN recovery request; endpoint HTTP 500 দিয়েছে। Workflow response body ইচ্ছাকৃতভাবে log করেনি, তাই নির্দিষ্ট SMTP/Auth error code এখনো অজানা।
- Run #11/#12-এর cooldown block হওয়া সঠিক fail-closed আচরণ; আগের HTTP 500 endpoint attempt-এর ৬০ মিনিট না পেরোনোয় পরবর্তী email request বন্ধ ছিল। কোনো workflow rerun বা নতুন recovery email dispatch করা হয়নি।
- Supabase connector দিয়ে Staging project metadata/unified logs পড়ার চেষ্টা করা হয়েছিল; connector permission denied করেছে। এই সীমাবদ্ধতার কারণে Auth log/SMTP stored config থেকে root cause independently নিশ্চিত করা যায়নি।
- Recovery workflow-এ নিরাপদ diagnostic update করা হয়েছে:
  - HTTP non-2xx response হলে শুধু allowlisted `code`, `error_code`, `error`, `message`, `msg` field-এর সীমিত sanitized text দেখাবে।
  - recipient email, full response body এবং অন্যান্য response field log করবে না।
  - Workflow commit: `ed78e66bd53ce788ffc6ef50b0ed4f191e5310d5`
- এটি observability fix; HTTP 500-এর root cause fix নয়। SMTP credential, sender/domain verification, Auth Hook এবং provider delivery state যাচাই না হওয়া পর্যন্ত কোনো recovery email retry করা যাবে না।
- OWNER/ADMIN/MEMBER password reset, fresh recovery link, এবং 3-account Staging Auth Preflight—কোনোটিই সফল বলে গণ্য নয়। Production app/database, Auth users/roles, schema, migration, Worker, Customer Order, Payment বা backup state পরিবর্তন হয়নি।
- পরবর্তী নিরাপদ ধাপ: Supabase Staging Dashboard-এর Auth Logs/SMTP configuration-এ HTTP 500-এর কারণ যাচাই; এরপরই সীমিত একবারের recovery attempt, তারপর সংশ্লিষ্ট account-এর password Secret update এবং read-only 3-account Auth Preflight।

## ৩০ নভেম্বর ২০২৬ — নতুন স্বাধীন OWNER / ADMIN / MEMBER Login Test ব্যবস্থা

ব্যবহারকারীর স্পষ্ট নির্দেশ অনুযায়ী পুরোনো Login Test workflow পুনরায় চালানো নয়; আলাদা নতুন workflow তৈরি করা হয়েছে।

- নতুন ফাইল: `.github/workflows/fresh-independent-staging-login-tests.yml`
- Commit: `2865761d52c592ab7bc7a6c370f71c18f85aba9a`
- নতুন workflow URL: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/fresh-independent-staging-login-tests.yml
- Trigger: শুধু manual `workflow_dispatch`; পুরোনো workflow-তে কোনো পরিবর্তন নয়।
- নির্বাচন: OWNER / ADMIN / MEMBER / ALL।
- তিনটি আলাদা job; প্রতিটি নিজস্ব Staging URL/key/password secret দিয়ে নতুন password-grant login request করে।
- প্রতিটি job exact email, pinned Auth UID এবং email confirmation timestamp যাচাই করে।
- Access token mask করে; password/token/response body প্রকাশ করে না।
- Target project ref স্থিরভাবে `awatzrapqrteybgspqlq`; Production ref `lztbbrzeuyjkuiyzrsxp` reject করে।
- এটি Auth/login read-only test; কোনো account, role, password, database, migration, Worker, payment বা Production resource পরিবর্তন করে না।

### নতুন workflow-এর বর্তমান অবস্থা ও সীমা
- GitHub-এ নতুন workflow file commit হয়েছে।
- এই কথোপকথনে workflow dispatch/run করার উপযুক্ত GitHub action tool পাওয়া যায়নি; তাই কোনো নতুন Run শুরু বা PASS/FAIL দাবি করা হয়নি।
- Runtime verification এখনো বাকি। GitHub Actions-এ নতুন workflow খুলে `Run workflow` থেকে `all` নির্বাচন করে একবার চালাতে হবে।
- Required existing Staging secrets: `STAGING_SUPABASE_URL`, `STAGING_SUPABASE_ANON_KEY`, `STAGING_OWNER_PASSWORD`, `STAGING_ADMIN_PASSWORD`, `STAGING_MEMBER_PASSWORD`। কোনো secret value এই নথিতে নেই।
- এই workflow login failure-কে account-specific job-এ আলাদা করে দেখাবে; এটি নিজে থেকে ভুল password, missing Auth user, unconfirmed email বা HTTP 500 সারায় না। কারণ নির্ণয়ের পর আলাদা Staging-only corrective change লাগতে পারে।
- পুরোনো `staging-auth-preflight-only.yml` এবং recovery workflow অক্ষত রাখা হয়েছে; নতুন workflow তাদের rerun নয়।
- Production অপরিবর্তিত।

**পরবর্তী একমাত্র পদক্ষেপ:** নতুন workflow-এর প্রথম manual Run-এর ফলাফল সংগ্রহ; তারপর যে role/job ব্যর্থ হবে শুধু তার নির্দিষ্ট কারণ অনুযায়ী Staging-এ সংশোধন।


### ৩০ নভেম্বর — নতুন workflow-এর পরবর্তী source review
- নতুন workflow source পুনরায় fetch করে OWNER / ADMIN / MEMBER তিনটি পৃথক job, manual-only trigger এবং Staging-only project guard যাচাই করা হয়েছে।
- ADMIN job-এর sanitized error-classification shell typo সংশোধন করা হয়েছে।
- সংশোধিত workflow blob SHA: `527e6a03ddc9deba1d03ba3dd49136457a3b94ac`
- এটি source review; GitHub Actions runtime run বা তিনটি account-এর login success-এর প্রমাণ নয়।


### নতুন Login Test Run #1 — ৩০ নভেম্বর ২০২৬
- Run ID: `46372192725`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46372192725
- Event: `workflow_dispatch`; input: `all`; branch: `main`
- OWNER job: FAIL — HTTP 400; Staging Auth credential/account lookup rejected.
- ADMIN job: FAIL — HTTP 400; Staging Auth credential/account lookup rejected.
- MEMBER job: FAIL — HTTP 400; Staging Auth credential/account lookup rejected.
- তিনটি job-এই Staging target validation সফল; Staging URL/project binding এবং প্রয়োজনীয় secrets non-empty ছিল। ব্যর্থতা password-grant Auth response-এ।
- HTTP 400-এর এই response একা দিয়ে account missing নাকি password mismatch তা আলাদা করা যায় না; Supabase Auth-এর নিরাপত্তাজনিত generic credential rejection হতে পারে। Auth Logs বা authenticated Staging user inspection ছাড়া অনুমান করে account/password পরিবর্তন করা হবে না।
- কোনো login সফল হয়নি (0/3)। কোনো user, password, role, database, migration বা Production resource পরিবর্তিত হয়নি।
- পরবর্তী blocker: Staging Dashboard Auth Logs / Users inspection-এর জন্য authenticated Supabase Dashboard access অথবা Staging SMTP recovery endpoint-এর HTTP 500 root-cause fix। CAPTCHA bypass করা হবে না।


## 2026-11-30 — Owner directive: Auto Work documentation withdrawn

- প্রকল্প-মালিকের নির্দেশে Admin Auto Work implementation/rollout এবং Member Auto Work commission policy-সংক্রান্ত তিনটি standalone documentation file repository থেকে delete করা হয়েছে:
  - `docs/ADMIN_AUTO_WORK_EARN_IMPLEMENTATION_BN.md`
  - `docs/ADMIN_AUTO_WORK_ROLLOUT_STATUS_BN.md`
  - `docs/MEMBER_AUTO_WORK_OWNER_COMMISSION_POLICY_BN.md`
- Deletion commits: `a084a5c868d6e31ca390e3f0348567eb5e0b0482`, `51da77e8ad431d5aba85bb586205752c868354a3`, `f5f1c3670d105594664c5b2802b0414d758df8f0`.
- Owner has cancelled further Auto Work system development. Do not resume Auto Work implementation unless the Owner explicitly requests it again.
- Scope limitation: this action removed the three standalone documentation files only. Auto Work source code, SQL migrations, GitHub workflow references, and any Supabase database/Auth objects were not removed by this action. Supabase Staging access remains denied, so no database changes were made. Production was not touched.


## 2026-11-30 — Owner নির্দেশ: পুরোনো Auto Work implementation সরিয়ে নতুন করে শুরু

Owner-এর নির্দেশে পুরোনো Auto Work / Work & Earn automation implementation-এর স্বতন্ত্র source artifacts main branch থেকে সরানো হয়েছে। এই পরিবর্তনে ৩০টি স্বতন্ত্র file delete করা হয়েছে: Auto Work architecture/policy docs, verifier scripts, read-only audit/test SQL, `project-automation-worker` Edge Function source, Auto Work/earning registry/project automation/local work execution migrations, এবং সংশ্লিষ্ট static-safety ও Staging worker GitHub Actions workflows।

এছাড়া `www/index.html` থেকে Admin Auto Work panel, Member Auto Work package/policy section, Owner Work Profit panel, legacy Work & Earn wallet RPC hooks এবং local-work UI script reference সরানো হয়েছে। `supabase/README.md` ও migration inventory/CI workflows থেকে ওই মুছে ফেলা migrations এবং Auto Work deployment/check references সরানো হয়েছে।

**সীমা ও বর্তমান অবস্থা:** GitHub main branch-এ এই source/document/UI/workflow removals commit হয়েছে। Supabase connector এখনও Permission Denied হওয়ায় কোনো Staging বা Production database schema, applied migration history, Auth user, ledger row, wallet/order/profile বা storage object মুছে ফেলা হয়নি। GitHub migration file মুছে ফেলা database-এ আগে apply হওয়া schema-কে rollback করে না। নতুন Auto Work implementation শুরু করার আগে database-এ পুরোনো objects আছে কি না তা আলাদা করে পর্যালোচনা ও প্রয়োজনীয় rollback/reset migration করতে হবে। Production-এ কোনো পরিবর্তন করা হয়নি।

**নতুন শুরু:** পুরোনো Auto Work source implementation পুনরায় সক্রিয় করা যাবে না; Owner-এর নতুন requirements নিয়ে আলাদা design ও implementation শুরু করতে হবে।

## ৩০ নভেম্বর ২০২৬ — Owner-এর নতুন করে শুরু করার নির্দেশ ও সম্পদ সংরক্ষণ পরিকল্পনা

Owner-এর সর্বশেষ নির্দেশ (৩০ নভেম্বর ২০২৬): MASTER WORLD VIP অ্যাপ এবং পুরোনো Auto Work / Automatic Work & Earning implementation আর প্রয়োজন নেই; সবকিছু নতুন করে তৈরি করতে চান। পুরোনো সমস্ত project details সংরক্ষণ করতে হবে, যাতে নতুন নির্মাণের সময় প্রয়োজনীয় সিদ্ধান্ত, নকশা, account/role requirements, নিরাপত্তা-শর্ত, পূর্বের ব্যর্থতা ও প্রমাণ হারিয়ে না যায়।

### সংরক্ষিত মূল রেফারেন্স
- GitHub repository: `rakib12301111-droid/master-world-vip`
- মূল ওয়েবসাইট: https://rakib12301111-droid.github.io/master-world-vip/
- Handover source: এই `PROJECT_HANDOVER_MASTER_BN.md` ফাইল; পূর্ববর্তী ২,০৪২ লাইনের project history, implementation notes, commit/run references, blockers ও user decisions অক্ষত রেখে এই নির্দেশ append করা হয়েছে।
- Staging Supabase project: `MASTER-WORLD-VIP-STAGING`, ref `awatzrapqrteybgspqlq`, region `ap-northeast-1`।
- Production Supabase project: `MASTER-WORLD-VIP`, ref `lztbbrzeuyjkuiyzrsxp`, region `ap-south-1`।
- Supabase credentials, passwords, access tokens, API secrets বা recovery codes এই নথিতে সংরক্ষণ করা যাবে না।

### নতুন নির্মাণের জন্য সংরক্ষিত প্রয়োজনীয়তা
- প্রথম অগ্রাধিকার: OWNER, ADMIN, MEMBER — তিনটি পৃথক account/login এবং সঠিক role-based permission।
- পরবর্তী অগ্রাধিকার: Owner-এর নতুন requirements অনুযায়ী সম্পূর্ণ নতুন Automatic Work & Earning system; পুরোনো Auto Work implementation-এ patch/continuation নয়।
- পূর্বে আলোচিত ব্যবসায়িক লক্ষ্য/নীতির রেফারেন্স: প্রকৃত customer ও order flow; 24/7 automated work engine; AI/data/document/PDF/image/website-monitoring ধরনের কাজ; verified work completion-এর পরই earning credit; USD ও BDT পৃথক ledger/display; dollar work volume high হলে Admin commission 35%, ordinary BDT work হলে 20%; member refund reserve, payment verification, anti-fraud এবং duplicate-payment prevention।
- উপরোক্ত পুরোনো requirements-গুলো archive/reference মাত্র; নতুন implementation-এর আগে Owner-এর সঙ্গে পুনরায় scope confirm করতে হবে।

### সর্বশেষ পরীক্ষার অবস্থা — পুরোনো সিস্টেম
- ৩০ নভেম্বর ২০২৬-এর স্বাধীন Staging login workflow Run `46372192725`: OWNER, ADMIN, MEMBER তিনটি job-ই HTTP 400; সফল login 0/3। এটি পুরোনো credentials/configuration-এর পরীক্ষার ফল, নতুন সিস্টেমের ফল নয়।
- Staging password recovery endpoint পূর্বে HTTP 500 দিয়েছে; Gmail custom SMTP configured ছিল, কিন্তু root cause নির্ধারিত হয়নি।
- Supabase connector দিয়ে Staging project `awatzrapqrteybgspqlq`-এর metadata read করতে গিয়ে Permission Denied পাওয়া গেছে; দুইটি connected Supabase link-এই একই সমস্যা। তাই এই session-এ Staging DB/Auth inspection বা reset করা যায়নি।
- পুরোনো handover-এর পূর্ববর্তী অংশে migration, worker, wallet, payment, backup ও health-monitoring-এর commit/run evidence সংরক্ষিত আছে। সেগুলোকে বর্তমান নতুন নির্মাণের verified functionality ধরে নেওয়া যাবে না।

### Reset / deletion scope ও safety record
- Owner বলেছেন অ্যাপসহ সবকিছু নতুন করে তৈরি করতে চান; পূর্বের সমস্ত details archive করতে বলেছেন।
- এই নথি update করে পুরোনো ইতিহাস সংরক্ষণ করা হয়েছে। **এই commit কেবল handover archive update; এটি কোনো application, repository, website, Supabase project/database, Auth account, GitHub Actions secret, DNS, storage বা payment resource delete/reset করেনি।**
- Supabase project access Permission Denied থাকায় Staging/Production database বা Auth reset/deletion এই session-এ সম্পাদন করা সম্ভব হয়নি।
- GitHub-এর উপলভ্য সংযুক্ত action-এ repository-wide delete/archive বা Supabase project delete action পাওয়া যায়নি; file-level changes সম্ভব হলেও সম্পূর্ণ app/repo deletion এই action দিয়ে করা যায় না।
- Owner-এর বর্তমান নতুন নির্দেশকে আগের “Production অক্ষত রাখুন” সীমার পরিবর্তে পূর্ণ নতুন নির্মাণের ইচ্ছা হিসেবে নথিভুক্ত করা হলো; তবু কোনো irreversible Production deletion, Supabase project deletion বা repo-wide deletion করার আগে export/backup তৈরি, সেটি খোলা যায় কি না যাচাই, এবং ঠিক কোন resource delete হবে তার final inventory প্রয়োজন।
- **কোনো deletion এখনো করা হয়নি।** Archive ও recoverable backup যাচাই না হওয়া পর্যন্ত source/data delete করা যাবে না। Git history-তে secrets থাকলে সেগুলো archive/export-এ plain text-এ কপি করা যাবে না।

### নতুন কাজ শুরুর ক্রম
1. এই handover ও বর্তমান repository snapshot সংরক্ষণ; backup/archive file integrity যাচাই।
2. Supabase project access পুনরুদ্ধার করে Staging ও Production-এর পৃথক inventory এবং database/Auth backup নেওয়া; backup recoverable কি না যাচাই।
3. নতুন app-এর জন্য আলাদা clean implementation/environment তৈরি; পুরোনো Production-কে backup/rollback reference হিসেবে অক্ষত রাখা যতক্ষণ না Owner-এর নতুন app acceptance test সম্পন্ন।
4. OWNER, ADMIN, MEMBER login ও permission tests 3/3 PASS।
5. তারপর নতুন Auto Work requirements final করে implementation ও end-to-end customer/order/payment/earning tests।
6. Owner-এর স্পষ্ট final deletion approval ও verified backups ছাড়া পুরোনো Production/database/repository স্থায়ীভাবে delete নয়।

**Current status:** Handover archive updated; deletion/reset not performed; Supabase Staging access remains blocked; new build not started.


## 1 ডিসেম্বর ২০২৬ — Backup Restore যাচাই ও দীর্ঘমেয়াদি R2 প্রস্তুতি

### Restore verification সংশোধন
- Workflow: `.github/workflows/backup-restore-preview.yml`
- Workflow commits: `55299aa9ba53b2a98fe06b260b1ee96e799ca67f`, `045ec93258e2ef38f8638392872bdc5cc7377fcb`
- পরিবর্তনের আগে Run `46485769904`-এর restore log-এ restored public table count `0` দেখা গিয়েছিল। আগের assertion শূন্যকেও গ্রহণ করত; তাই ওই restore-কে application restore হিসেবে PASS ধরা যাবে না।
- নতুন workflow backup নেওয়ার সময় source database-এর public ordinary/partitioned table count নথিভুক্ত করে; isolated restore-এর পরে একই count নিয়ে exact equality assertion চালায়। mismatch হলে workflow fail করবে। source ও restored count দুটোই artifact report-এ থাকবে।
- এটি table-count consistency gate; table data row count, object-by-object checksum, Supabase-managed Auth/Storage/Realtime platform data-এর পূর্ণাঙ্গ recovery test নয়। এই সীমা স্পষ্ট রাখতে হবে।
- Production database-এ কোনো write, migration apply বা migration-history repair এই পরিবর্তনে করা হয়নি।

### Cloudflare R2 off-site backup integration
- চারটি optional GitHub Actions secret configure থাকলে workflow private R2 bucket-এ encrypted dump ও non-secret restore report upload করবে: `R2_ACCOUNT_ID`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_BUCKET`।
- কোনো secret value repository বা chat-এ লেখা হয়নি। চারটি secret অনুপস্থিত থাকলে R2 upload skip করে warning দেখাবে।
- R2 bucket তৈরি, credentials provision, lifecycle/retention policy এবং বাস্তব R2 upload এখনো independently verified নয়। তাই long-term off-site backup এখনো সম্পূর্ণ বলে গণ্য নয়।
- GitHub Artifact retention এখনো ৭ দিন; R2 configured না হওয়া পর্যন্ত এটি একমাত্র workflow artifact copy।

### পরবর্তী যাচাই
1. নতুন backup workflow run-এর log-এ source/restored public table count সমান এবং `RESTORE_TABLE_COUNT_MATCH=PASS` নিশ্চিত করতে হবে।
2. R2 secrets configure হলে নতুন run-এ R2 upload success এবং bucket-এ encrypted object উপস্থিতি যাচাই করতে হবে।
3. পরবর্তী ধাপে isolated restore থেকে গুরুত্বপূর্ণ table/row count ও schema inventory যাচাই বাড়াতে হবে; Auth managed data-র জন্য পৃথক Supabase recovery strategy লাগবে।
4. OWNER/ADMIN/MEMBER live Auth ও role negative tests এখনো NOT RUN; login disabled থাকবে।
5. Automatic Work-এর order/plan/queue/worker/wallet/commission backend এখনো fresh rebuild branch-এ সম্পূর্ণ সংযুক্ত নয়।
6. Production migration এখনো বন্ধ; backup/restore readiness এবং পৃথক live security validation না হওয়া পর্যন্ত কোনো migration apply নয়।


## ১ ডিসেম্বর ২০২৬ — Backup pipeline hardening, target lock ও live blockers

### GitHub workflow updates
- Commit `55299aa9ba53b2a98fe06b260b1ee96e799ca67f`: Restore source/restored public table-count equality check এবং optional R2 upload path যোগ।
- Commit `045ec93258e2ef38f8638392872bdc5cc7377fcb`: R2 upload migration-preview result-এর ওপর নির্ভরশীল না করে backup success-এর ওপর নির্ভরশীল করা।
- Commit `4469b59cc0e10096e07fa1a776e53e2be50800d4`: public schema-র প্রতিটি table-এর source বনাম restored row-count exact diff check; GitHub Artifact retention ৭ দিন থেকে ৯০ দিন।
- Commit `2d26e22a1e0bd2116a8a56c96699397e7bad8688`: scheduled workflow-এর DB secret `NEW_SUPABASE_DB_URL`-এ পরিবর্তন; URI username অবশ্যই `postgres.arjgfuerunsxkonfkord` হতে হবে। এতে legacy project ref-এ ভুল করে backup/preview চালানো fail-closed হবে।
- Commit `a9b2180f92ff6ac6dcc39d6f5475738fefc44e34`: Restore check fail হলেও encrypted backup R2-তে upload করার সুযোগ রাখা হয়েছে; যেসব non-secret report তৈরি হয়েছে কেবল সেগুলোই conditional copy হবে।

### Evidence — scope আলাদা করে বুঝতে হবে
- Run `46496314727` সফল হয়েছিল এবং source/restored public table count ৪/৪ মিলেছিল। তবে এই run-টি target-ref lock যোগ হওয়ার আগের commit-এ চলেছিল; তাই এটিকে approved new project-এর চূড়ান্ত প্রমাণ হিসেবে ব্যবহার করা যাবে না। Log: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46496314727
- Run `46497194584` row-count verification update-এর পর SUCCESS হয়েছে। Log-এ source/restored public table count ৪/৪, `RESTORE_TABLE_COUNT_MATCH=PASS`, `RESTORE_PUBLIC_ROW_COUNTS_MATCH=PASS`; তবে এই run-এ exact target-ref lock তখনো যুক্ত হয়নি, তাই এটি target-specific proof নয়। R2 upload skipped হয়েছে; চারটি R2 secret configure করা নেই বা সম্পূর্ণ নয়। https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46497194584
- Run `46497306388` exact target-ref guard যোগ হওয়ার পর তৈরি হয়েছে; শেষবার যাচাইয়ের সময় pending ছিল। এই run-ই পরবর্তী authoritative target-locked verification; completion না হওয়া পর্যন্ত PASS লেখা যাবে না। https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46497306388
- পূর্ববর্তী R2-enabled workflow run-এ R2 upload skipped হয়েছিল; চারটি secret configure করা নেই বা সম্পূর্ণ নয়। তাই R2-তে persistent off-site backup এখনো configured/verified নয়।

### Backup acceptance scope ও সীমা
- Current hardening source-এ public table count এবং public table-wise row count match করা হয়; mismatch হলে workflow fail হবে।
- এটি schema object definitions, row contents/checksum, sequences, large objects, extensions, Auth-managed users, Storage objects, Realtime/platform configuration-এর পূর্ণাঙ্গ disaster-recovery proof নয়। আলাদা verification প্রয়োজন।
- GitHub Artifact retention এখন ৯০ দিন; এটি স্থায়ী storage নয়। R2 upload বাস্তবে সফল না হওয়া পর্যন্ত off-site retention gate CLOSED থাকবে।

### Live Supabase access ও release blockers
- Supabase connector-এর উপলভ্য account links-এ `list_projects` খালি এবং target `arjgfuerunsxkonfkord`-এ `get_project` Permission Denied। তাই Auth UUID, live schema read-back, Edge Function deployment বা live login test করা যাচ্ছে না।
- GitHub Actions-এর target-locked DB workflow সম্পন্ন হলে তার ফলাফল দেখা যাবে; কিন্তু GitHub secret values পড়া যায় না এবং connector permission bypass করা হয়নি।
- OWNER/ADMIN/MEMBER live Auth/role tests NOT RUN; login/recovery controls disabled থাকবে।
- Auto Work-এর production backend, payment verification, queue/worker, wallet/commission settlement live connected নয়। Plan policy source doc-এ আছে, implementation complete নয়।
- Production migration/apply, role seeding, Auth provisioning, Edge Function deploy করা হয়নি। পুরোনো project ref `lztbbrzeuyjkuiyzrsxp` অপরিবর্তিত রাখতে হবে।

### Next safe steps
1. Run `46497306388` শেষ হলে target ref guard, public table count এবং public row-count diff logs যাচাই; fail হলে root cause ঠিক করে নতুন run।
2. Cloudflare R2 bucket ও scoped credentials owner-side-এ provision করে GitHub Actions secrets `R2_ACCOUNT_ID`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_BUCKET` যোগ; secret values chat-এ দেওয়া যাবে না। তারপর upload এবং object read-back verify।
3. Supabase connector-এ target project owning organization-এর Owner/Admin access reconnect করে read-only project list/get_project সফল করা।
4. তারপরই Auth provisioning, migration review/isolated test, Edge Function deploy ও live role tests; Production migration এখনো release gate-এ বন্ধ।
5. Auto Work backend-এর schema/API/worker/payment provider integration পৃথকভাবে implement ও test; কোনো fabricated customer order বা earnings নয়।


## ১ ডিসেম্বর ২০২৬ — Exact target-locked backup result (Run 46497306388)

- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46497306388 — SUCCESS.
- Target guard passed for approved project ref `arjgfuerunsxkonfkord`; connection host was Supabase Session Pooler `aws-1-ap-southeast-2.pooler.supabase.com:5432`. Secret value প্রকাশ করা হয়নি।
- Exact target database-এর public table count: source `0`, isolated restore `0`; `RESTORE_TABLE_COUNT_MATCH=PASS` এবং `RESTORE_PUBLIC_ROW_COUNTS_MATCH=PASS`। এটি empty public schema-র exact restore consistency মাত্র; application schema/data recovery সফল হয়েছে—এমন প্রমাণ নয়।
- Remote migration history-তে কোনো migration version রেকর্ড নেই; local branch-এর ৩০টি migration pending হিসেবে dry-run-এ দেখানো হয়েছে। Dry-run সফল, কোনো migration push/apply হয়নি।
- R2 upload skipped: `R2_ACCOUNT_ID`, `R2_ACCESS_KEY_ID`, `R2_SECRET_ACCESS_KEY`, `R2_BUCKET` secrets অনুপস্থিত। Encrypted GitHub artifact retention ৯০ দিন; স্থায়ী off-site backup নেই।
- Previous non-target-locked run `46497194584`-এ ৪টি public table restore হয়েছিল, কিন্তু exact target guard ছিল না। ওই ফলাফলকে নতুন project-এর schema ধরে নেওয়া যাবে না; দুই connection secret-এর target identity আলাদা করে যাচাই করা জরুরি।
- সিদ্ধান্ত: approved new project এখনো empty/uninitialized বলে প্রতীয়মান; ৩০টি pending migration review না করে, schema inventory/restore scope নিশ্চিত না করে এবং user-এর Production migration hold না তুলে কোনো migration apply করা যাবে না।
- Latest workflow hardening commit `a9b2180f92ff6ac6dcc39d6f5475738fefc44e34`; Run `46497984182`-এ R2 upload resilience change-এর repeat validation queued/in progress ছিল।

- Run `46497306388` encrypted artifact: `master-world-vip-encrypted-backup-46497306388`, artifact ID `15415172798`, size 313,551 bytes, expiry `2027-02-28T19:37:42Z` (GitHub 90-day retention). Artifact page: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46497306388/artifacts/15415172798 . এটি exact target-এর encrypted logical backup; public schema-তে বর্তমানে শূন্য table থাকায় এটিকে populated application backup বলা যাবে না।


## ১ ডিসেম্বর ২০২৬ — GitHub CI/Pages audit এবং পরবর্তী blockers

### Live Pages verification correction
- Commit `5c9d44c9177f7b53f4dfe6c68b3ab2d6e6137ca6`: Pages workflow-এর পুরোনো `adminAutoWorkPanel` / `admin_auto_work_overview` static HTML marker বাদ দিয়ে বাস্তব `www/admin-dashboard.js` module পরীক্ষা যোগ করা হয়েছে। বর্তমান module runtime-এ server role verification-এর পরে panel তৈরি করে; তাই panel ID HTML-এ থাকা বাধ্যতামূলক নয়।
- Commit `10ece791c7e37b9165abebdff8817bd8f8b7fd59`: `NOT READY` marker কেবল Admin dashboard JavaScript-এ যাচাই করা হয়েছে, HTML-এ নয়।
- Pages deploy + live verification Run `46499596313` SUCCESS; build, deploy এবং live verification—তিনটি job-ই PASS। https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46499596313

### Supabase migration safety workflow repair এবং ফলাফল
- Commit `bfccc92284f0b910b10b98fcccca192801015aa2`: migration safety workflow থেকে incomplete placeholder steps সরানো হয়েছে।
- Commit `6cb038b96f7e75b4c9bf6af8bad7e47d0e7a9331`: dangling `if: always()`-only step সরানো হয়েছে; এর পর workflow parse হয়ে বাস্তব static checks চালিয়েছে।
- Run `46499138930` এখন YAML/job-level failure নয়; বাস্তব readiness script `verify-community-live-readiness.py`-তে থেমেছে। PASS: inline JS, membership helper, Free/Paid customer-order gates, finance ledger, payout/refund, Admin dashboard source, Admin dashboard JS syntax. FAIL: (1) production workflow-এ SQL migration list-এর exact coverage parser, (2) তিনটি required migration main branch-এ অনুপস্থিত: `20261123100000_work_earn_job_board.sql`, `20261126100000_earning_project_registry.sql`, `20261126110000_project_automation_engine.sql`. Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46499138930
- এই missing migrations এবং worker code অন্য audit/planning branch-এ আছে; main-এ merge/port করা হয়নি। তাদের dependency, current role model ও target-project compatibility review ছাড়া main/Production-এ কপি বা apply করা যাবে না। এই FAIL-কে suppress করা হয়নি।

### Connected app read-only check
- Supabase connector-এর Primary এবং MASTER WORLD VIP—দুই link-এ `list_projects` empty; target `arjgfuerunsxkonfkord`-এ read permission নেই। কোনো DB write/deploy করা হয়নি।
- Railway workspace `rakib12301111-droid's Projects` পাওয়া গেছে, কিন্তু project count 0 এবং accessible projects list empty। কোনো Railway project/service/bucket তৈরি করা হয়নি; billing/resource side effect এড়ানো হয়েছে।
- Cloudflare R2-এর চারটি GitHub Actions secret এখনো অনুপস্থিত; latest target-locked Backup Run `46497984182` SUCCESS হলেও R2 step skipped। GitHub encrypted artifact ID `15415172798` ৯০ দিন রাখা হয়েছে; এটি স্থায়ী off-site backup নয়।

### Release status — source vs live আলাদা
- Published legacy Pages site static verification PASS; এটি fresh rebuild branch বা Supabase Auth/Auto Work live হওয়ার প্রমাণ নয়।
- Fresh rebuild branch `clean-rebuild-master-world-vip`-এ OWNER/ADMIN/MEMBER role-gate foundation ও dashboard scaffolds আছে; live Auth/role tests NOT RUN এবং login disabled।
- Fresh rebuild branch-এ Auto Work plan-access policy আছে; কিন্তু plan entitlement migration, customer order funding, business task queue/worker, payment provider webhook, wallet settlement ও commission execution backend এখনো implemented/deployed নয়।
- User policy: কেবল একটি Owner-designated ADMIN UUID Free Plan পাবে; অন্য Admin ও সব Member-এর জন্য Free Plan নেই; Member-এর জন্য active verified Paid Plan আবশ্যক; role/plan checks সব API, queue, worker ও payout path-এ server-side হতে হবে। USD/high-volume commission 35%, ordinary BDT commission 20%; বাস্তব settled customer income ছাড়া কোনো earning/commission record নয়।
- No Production migration, no Auth user provisioning, no Edge Function deployment, no worker activation, no real payment/payout.

### পরবর্তী নিরাপদ ধাপ
1. Main legacy workflow ও fresh rebuild-এর migration chain আলাদা রাখুন; old project ref `lztbbrzeuyjkuiyzrsxp`-এ কোনো নতুন কাজ নয়।
2. Fresh rebuild branch-এ role/auth এবং Auto Work entitlement backend source + disposable tests তৈরি করুন; live deploy কেবল target project access ও successful read-back-এর পর।
3. Supabase owning account reconnect করে target project read-only list/get permission নিশ্চিত করুন।
4. R2 secrets user-side-এ configure হলে upload এবং object read-back test করুন।
5. Railway project/service তৈরি নয় যতক্ষণ না existing project/hosting প্রয়োজন ও billing scope স্পষ্ট হয়।


## ১ ডিসেম্বর ২০২৬ — Supabase Management API Access Diagnostic: HTTP 403

### প্রাপ্ত বাস্তব প্রমাণ
- GitHub Actions diagnostic request: `GET https://api.supabase.com/v1/projects`
- Response: HTTP `403 Forbidden`
- Workflow step message: `Supabase Management API returned HTTP 403`; response body নিরাপত্তার জন্য log-এ প্রকাশ করা হয়নি।
- ফলে target project `arjgfuerunsxkonfkord`-এর visibility check পর্যন্ত পৌঁছায়নি। এই run থেকে project অনুপস্থিত, Database permission ব্যর্থ, বা Edge Functions permission ব্যর্থ—কোনোটিই সিদ্ধান্ত করা যাবে না।
- HTTP 403 হলো authorization/scope/role বাধা; token secret GitHub-এ আছে বা Last updated `now`—এটি শুধু secret update-এর প্রমাণ, Supabase API access সফল হওয়ার প্রমাণ নয়।

### সম্ভাব্য কারণ ও সীমা
- বর্তমান diagnostic পুরো organization/project তালিকা পড়তে `GET /v1/projects` ব্যবহার করছে।
- Project-scoped token-এ কেবল একটি নির্বাচিত project-এর permission থাকলে account-wide project-list endpoint-এ প্রয়োজনীয় scope নাও থাকতে পারে।
- তাই `Account and organization → Projects (account-wide) → Read only` অনুমতি এই নির্দিষ্ট list endpoint-এর জন্য প্রয়োজন হতে পারে। এটি এখনো পরীক্ষিত নয়; HTTP 403 response body ইচ্ছাকৃতভাবে suppress করা হয়েছে।
- এই অনুমতি দিলেই যে project-scoped token-এর অন্য API permission বা target project access নিশ্চিত হবে, তা ধরে নেওয়া যাবে না।

### পরবর্তী নিরাপদ পদক্ষেপ
1. Supabase Access Tokens-এ `MASTER_WORLD_VIP_GITHUB_NEW_2` (অথবা বর্তমানে ব্যবহৃত নতুন token)-এর scope পর্যালোচনা করতে হবে।
2. প্রথম পছন্দ: diagnostic workflow-কে account-wide list endpoint-এর বদলে নির্দিষ্ট project endpoint `GET /v1/projects/arjgfuerunsxkonfkord` ব্যবহার করানো, যদি Supabase token scope-এ ওই project endpoint সমর্থিত হয়। এতে account-wide Projects permission এড়ানো যেতে পারে। তবে workflow source path ও endpoint-এর live response যাচাই না করে পরিবর্তন করা যাবে না।
3. যদি workflow আপাতত `GET /v1/projects`-ই ব্যবহার করে, তাহলে সীমিত অতিরিক্ত permission হিসেবে কেবল `Projects (account-wide) → Read only` দেওয়া যেতে পারে; `SQL snippets` এবং `Organization settings` No Access থাকবে। কোনো Account-wide Write permission নয়।
4. Permission পরিবর্তন/নতুন token হলে GitHub repository secret `SUPABASE_ACCESS_TOKEN`-এ value আপডেট করে diagnostic পুনরায় চালাতে হবে। Secret value কখনো log বা chat-এ প্রকাশ নয়।
5. Diagnostic-এ exact target ref দৃশ্যমান এবং project metadata ফেরত এলেই কেবল Project visibility PASS লেখা যাবে। Database, Migration ও Edge Function permission পৃথকভাবে যাচাই করতে হবে।
6. Production migration, migration-history repair, Auth provisioning, Edge Function deployment—সবই আপাতত HOLD। আলাদা স্পষ্ট Production approval ও বিদ্যমান backup/restore safety gate ছাড়া কোনো live write নয়।

### বর্তমান অবস্থা
- `SUPABASE_ACCESS_TOKEN` GitHub Repository Secret-এর Last updated `now`—ব্যবহারকারীর UI screenshot অনুযায়ী; secret value স্বাধীনভাবে দেখা/যাচাই করা হয়নি।
- Management API access: **BLOCKED — HTTP 403**।
- Exact project visibility: **NOT VERIFIED**।
- Database/Migrations/Edge Functions access: **NOT VERIFIED**।
- পরবর্তী একমাত্র প্রয়োজনীয় পদক্ষেপ: token scope-এ account-wide Projects Read-only যোগ করে পুনরায় diagnostic চালানো, অথবা workflow-কে exact project endpoint-এ নিরাপদে পরিবর্তন করে পরীক্ষা করা।

## ১ ডিসেম্বর ২০২৬ — Supabase token diagnostic correction (exact-project endpoint)

- পূর্বের diagnostic-এর ভুল: project-scoped token থাকা অবস্থায় workflow `GET /v1/projects` দিয়ে পুরো account-এর project list চাইছিল। এটি account-wide listing permission দাবি করে এবং নির্দিষ্ট project-এর access পরীক্ষা করার জন্য অপ্রয়োজনীয়। HTTP 403-কে তাই token ভুল/target missing-এর প্রমাণ হিসেবে ধরা যায় না।
- সংশোধন: নতুন workflow `.github/workflows/supabase-exact-project-access.yml` যোগ করা হয়েছে।
- Commit: `7a59dd2f9e961db153e76e3132a3509eb9b3d99d`
- Workflow সরাসরি approved target `arjgfuerunsxkonfkord`-এর metadata endpoint `GET /v1/projects/arjgfuerunsxkonfkord` ব্যবহার করে; account-wide `GET /v1/projects` আর ব্যবহার করে না।
- Workflow শুধু `SUPABASE_ACCESS_TOKEN` secret উপস্থিত কি না পরীক্ষা করে; token value কখনো print করে না। HTTP status অনুযায়ী 401/403/404-এর নিরাপদ error category দেখায়। HTTP 200 হলেও returned project id exact target-এর সঙ্গে না মিললে fail করে।
- Trigger: main-এ workflow file push হলে স্বয়ংক্রিয়ভাবে, অথবা manual `workflow_dispatch`।
- Workflow run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/supabase-exact-project-access.yml
- বর্তমান অবস্থা: workflow commit হয়েছে; GitHub Actions-এর বাস্তব run result এখনো এই নথি আপডেটের সময় read-back করা হয়নি। Run SUCCESS এবং `TARGET_VISIBLE=PASS` না দেখা পর্যন্ত project access PASS বলা যাবে না।
- এই diagnostic কেবল project metadata read করে। Database, Migration, API-key secrets বা Edge Functions-এর permission আলাদাভাবে পরীক্ষা করা বাকি। কোনো migration apply, Auth provisioning বা Edge Function deploy করা হয়নি।
- Production migration hold এবং backup/restore safety gates অপরিবর্তিত।


## ১ ডিসেম্বর ২০২৬ — Supabase Database ও Edge Functions Read Permission Check

### নতুন workflow source update
- File: `.github/workflows/supabase-permission-check.yml`
- Commit: `507a400dac583f0e35c219af2305077f444e8364`
- Workflow: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/supabase-permission-check.yml
- Exact target: `arjgfuerunsxkonfkord` (MASTER-WORLD-VIP-NEW)।
- এটি project metadata endpoint নয়; পৃথক read-only Management API endpoint পরীক্ষা করে:
  - Database read: `GET /v1/projects/{ref}/types/typescript`
  - Edge Functions read: `GET /v1/projects/{ref}/functions`
- Secret কেবল environment-এ ব্যবহার হয়; token value print করা হয় না। HTTP failure হলে status ও Supabase-এর `missing_permissions` field থাকলে শুধু permission name দেখায়।
- Workflow-তে কোনো database write, SQL execution, migration, function deployment বা live data mutation নেই।
- Trigger: main-এ workflow file পরিবর্তন হলে push trigger; manual `workflow_dispatch`-ও আছে।

### Run status — প্রমাণের সীমা
- আগের exact-project metadata workflow-এর run সবুজ হয়েছে বলে ব্যবহারকারী নিশ্চিত করেছেন; এই তথ্য user-reported, এখানে run/job log স্বাধীনভাবে read-back করা হয়নি।
- নতুন Read Permission Check workflow commit হয়েছে এবং push trigger নির্ধারিত; কিন্তু এই নথি আপডেটের সময় এর নির্দিষ্ট run ID, job result ও step logs স্বাধীনভাবে যাচাই করা হয়নি। তাই Database Read ও Edge Functions Read-কে এখনো PASS বলা যাবে না।
- পরবর্তী পদক্ষেপ: উপরের Actions link খুলে সর্বশেষ `Supabase Database and Edge Functions Permission Check` run-এর ফলাফল দেখা। উভয় endpoint 200/step PASS হলেই কেবল Read permission PASS নথিভুক্ত হবে।
- Read PASS হলেও Database Write, Migration Write ও Edge Functions Deploy permission প্রমাণিত হয় না; সেগুলো পৃথকভাবে, non-mutating preflight দিয়ে যাচাই করতে হবে।

### নিরাপত্তা ও Supabase token scope নোট
- Supabase-এর ৬ অক্টোবর ২০২৬-এর Scoped PAT ঘোষণায় token-কে নির্দিষ্ট project/organization এবং capability-ভিত্তিক Read বা Read-Write scope-এ সীমাবদ্ধ করার কথা বলা হয়েছে। Token তৈরি হওয়ার পর scope বদলানো যায় না; scope বদলাতে হলে নতুন token তৈরি করতে হয়। Token-এর access ব্যবহারকারীর নিজস্ব Supabase role-এর চেয়ে বেশি হতে পারে না।
- Reference: https://supabase.com/changelog/scoped-personal-access-tokens-ga
- তাই শুধু এই permission check fail করলে token secret বদলানো বা broad account-wide Write permission যোগ করা যাবে না; প্রথমে response-এর exact missing permission এবং token-এর selected project scope মিলিয়ে দেখতে হবে।

### অপরিবর্তিত release gate
- Production Migration: HOLD.
- Database writes / schema changes: NOT RUN.
- Edge Function deployment: NOT RUN.
- Auth provisioning ও live role test: NOT RUN.
- কোনো production-impacting কাজের আগে encrypted recoverable backup, সফল restore test, dry-run এবং পৃথক explicit approval বাধ্যতামূলক।


## ২ ডিসেম্বর ২০২৬ — সর্বশেষ GitHub Actions ব্যর্থতা Audit

### Audit-এর পরিধি
- Repository: `rakib12301111-droid/master-world-vip`
- GitHub Actions API থেকে সর্বশেষ ১০০টি Run পড়া হয়েছে; API-তে repository-র মোট ঐতিহাসিক Run count ছিল ৪,২১৪।
- এই অংশটি সর্বশেষ ১০০টি Run-এর audit; ৪,২১৪টি Run-এর সম্পূর্ণ পৃষ্ঠা-ভিত্তিক historical audit নয়।
- সর্বশেষ Run সময়: ২ ডিসেম্বর ২০২৬, ০২:৪৬ UTC।
- কোনো Production migration, migration-history repair, database write, Auth invite retry বা login activation করা হয়নি।

### সর্বশেষ গুরুত্বপূর্ণ Run ও বাস্তব ফল

1. **Referral Rewards — FAILED**
   - Run #20, ID `46797605944`
   - URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46797605944
   - Job step `Validate protected secrets` ব্যর্থ।
   - Log-এ স্পষ্ট: `Missing SUPABASE_URL Actions secret.`
   - `SUPABASE_URL` এবং `REFERRAL_CRON_SECRET` environment value ফাঁকা দেখা গেছে; প্রথম validation-এই থেমেছে, referral processing step skipped।
   - Workflow source `.github/workflows/process-referral-rewards.yml` বর্তমানে `secrets.SUPABASE_URL` ও `secrets.REFERRAL_CRON_SECRET` প্রত্যাশা করে।
   - সমাধানের জন্য সঠিক repository secret mapping/value owner-side-এ যাচাই প্রয়োজন; কোনো secret value এই নথিতে রাখা যাবে না।

2. **Read-only Health Check — SUCCESS**
   - Run #10, ID `46788639379`
   - URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46788639379
   - ২ ডিসেম্বর ২০২৬-এর সর্বশেষ Read-only Health Check সফল। এটি health workflow-এর সফলতা; অন্য workflow বা MEMBER login সফল হওয়ার প্রমাণ নয়।

3. **Android APK Build — FAILED**
   - Run #35, ID `46729840999`
   - URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46729840999
   - Job: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46729840999/job/142937861651
   - ব্যর্থ ধাপ: `Build installable debug APK`; Java compilation task `:app:compileDebugJavaWithJavac`।
   - Compiler log-এ `WifiControlActivity.java:281` থেকে literal backslash/newline escape sequence (`\n`) Java source code-এ থাকার কারণে `illegal character: '\\'` দেখা গেছে; মোট ১০০টি compile error রিপোর্ট হয়েছে।
   - APK artifact upload step skipped; এই Run থেকে installable APK তৈরি হয়নি।
   - সংশোধনের আগে source file ও সংশ্লিষ্ট branch/PR diff পর্যালোচনা প্রয়োজন।

4. **Supabase Migration Verification — FAILED**
   - সর্বশেষ দৃশ্যমান Run #659, ID `46729807547`
   - URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46729807547
   - Branch: `feature/mw-vip-dual-connection-modes-20261202`; PR #53-এর সঙ্গে যুক্ত।
   - সর্বশেষ ১০০টি Run-এ এই workflow-এর বহু ধারাবাহিক failure (Run #610–659 পরিসরে একাধিক) দেখা গেছে।
   - Run #659-এর Jobs endpoint থেকে কোনো job record ফেরত আসেনি; তাই ওই নির্দিষ্ট Run-এর failure step/log এই audit-এ নিশ্চিত করা যায়নি।
   - আলাদা DB Safety Pipeline-এর migration preview-তে migration-history mismatch নিশ্চিত হয়েছে; সেটিকে এই workflow-এর নির্দিষ্ট failure কারণ ধরে নেওয়া যাবে না।

5. **DB Safety Pipeline — FAILED, তবে Backup ও Restore ধাপ সফল**
   - Run #125, ID `46729370948`
   - URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46729370948
   - Job: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46729370948/job/142936177360
   - Session Pooler URI validation সফল।
   - Encrypted full logical backup তৈরি সফল।
   - Disposable test database-এ backup decrypt ও restore test সফল।
   - Remote migration history inspect সফল।
   - **Migration Preview ব্যর্থ:** `Remote migration versions not found in local migrations directory.`
   - Encrypted backup/test report artifact upload সফল; Cloudflare R2 copy ধাপ skipped।
   - সুতরাং backup ও restore test-এর ওই Run-এ সফলতা নথিভুক্ত; কিন্তু migration preview PASS নয় এবং Production migration apply হয়নি।

6. **OWNER/ADMIN/MEMBER Auth Provisioning — FAILED**
   - Run #7, ID `46704456478`
   - URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704456478
   - Job: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704456478/job/142846608977
   - Log result: `OWNER|OK`, `ADMIN|OK`, `MEMBER|ROLE_ROW_MISSING`, `PERMISSION_CHECK|PASS`।
   - OWNER ও ADMIN mapping check এবং database permission-boundary check সফল; MEMBER role mapping অনুপস্থিত থাকায় workflow failure।
   - MEMBER Auth account/invitation/email verification/login PASS হিসেবে গণ্য নয়। কোনো পুনরায় invitation পাঠানো হয়নি।

### নিরাপত্তা সিদ্ধান্ত ও পরবর্তী কাজ
- **Production Migration: HOLD.** Remote/local migration history reconcile না করে migration repair বা apply নয়।
- **MEMBER Login: HOLD.** MEMBER-এর Auth user, exact role mapping, email verification, login এবং role permission test আলাদাভাবে সফল না হওয়া পর্যন্ত login enabled বলা যাবে না।
- **APK release: HOLD.** Java source-এর literal escape sequence সংশোধন ও নতুন APK build সফল না হওয়া পর্যন্ত APK release নয়।
- **Referral automation: HOLD.** GitHub Actions-এ প্রয়োজনীয় secret mapping owner-side-এ যাচাই না হওয়া পর্যন্ত retry নয়।
- **Health Check SUCCESS** কেবল read-only health workflow-এর ফল হিসেবে থাকবে।
- এই audit-এ কোনো secret value, password, token বা personal email লেখা হয়নি।
- পরবর্তী কাজের ক্রম: (১) Referral workflow secret-name mapping যাচাই, (২) APK Java source/PR সংশোধন, (৩) migration workflow-এর প্রকৃত job/log ও remote migration history নিরাপদে reconcile, (৪) MEMBER-এর Auth/role state যাচাই। Production write/approval gate অপরিবর্তিত।


### Audit follow-up — ২ ডিসেম্বর ২০২৬, ১১:১০ UTC
- Handover update commit-এর পর সর্বশেষ ১০০টি Run পুনরায় পড়া হয়েছে; এই নতুন window-এর সময়সীমা: ১ ডিসেম্বর ১৬:০২:৫০ UTC থেকে ২ ডিসেম্বর ১১:১০:২৬ UTC।
- এই ১০০টির মধ্যে **৫৬টি Run-এর conclusion = failure**।
- Failure breakdown: Supabase Migration Verification ৫১টি; Android APK Build ২টি; Referral Rewards ১টি; DB Safety Pipeline ১টি; Auth Provisioning ১টি।
- একই window-এ Android APK Build-এর ১৭টির মধ্যে ১৫টি success ও ২টি failure; Auth Provisioning-এর ২টির মধ্যে ১টি success ও ১টি failure।
- Handover update-এর কারণে GitHub Pages build/deployment Run ID `46868548023` তৈরি হয়েছে; সর্বশেষ read-back-এ status `in_progress`, conclusion এখনো নেই। তাই Pages deployment success এখনো নিশ্চিত নয়।
- এই follow-up-এও কোনো Production database write, migration apply/repair, Auth invite retry বা login activation করা হয়নি।


## ২ ডিসেম্বর ২০২৬ — CI Failure Remediation Update

### Feature branch source correction
- Branch: `feature/mw-vip-dual-connection-modes-20261202`.
- Android source: `android-app/app/src/main/java/com/masterworldvip/app/WifiControlActivity.java`.
- Commit: `3a3bc7f55f282506c90ae7820c11f598a9dd0e92`.
- Finding: newly inserted connection-mode Java methods contained 81 literal backslash-`n` escape sequences rather than real line breaks; this caused the earlier Java compiler errors.
- Change: converted only that inserted method block to actual source newlines; no Wi-Fi credentials, permissions, or production data were changed.
- New Android build Run ID: `46871095324`; URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46871095324
- Latest read-back during this update: build job was still `in_progress`; APK success is NOT YET VERIFIED.

### Migration verification workflow source correction
- Branch: `feature/mw-vip-dual-connection-modes-20261202`.
- File: `.github/workflows/verify-supabase-migrations.yml`.
- Commit: `d3f8aa0042792c5c2076d1bd27bb66c86a334099`.
- Finding: four workflow steps had only a display name (one also had an `if`) but no `run` or `uses`, and no corresponding script command was present in those steps. These were incomplete placeholders, not working tests.
- Change: removed only those four non-executable placeholder steps. No live database action was added.
- A push Run `46871081796` was created at the preceding Android-source commit and ended failure with no job records; this does not verify the corrected workflow commit. A fresh successful migration-verification Run is still required.
- The removal means registry/automation/staging-specific checks are not currently performed by this workflow; they must be implemented as real tests before claiming those checks pass.

### Remaining blockers — cannot be truthfully greened by code-only edits
- Referral rewards Run `46797605944`: required GitHub Actions secrets `SUPABASE_URL` and `REFERRAL_CRON_SECRET` are missing/empty in the workflow environment. Secret values cannot be read or set through the available GitHub connection. Do not skip validation or convert this into a false green.
- DB Safety Run `46729370948`: encrypted backup and isolated restore test passed; migration preview failed because remote migration versions are missing from the local migrations directory. Do not suppress the preview, repair migration history, or apply migrations without exact evidence and separate approval.
- Auth provisioning Run `46704456478`: MEMBER role mapping returned `ROLE_ROW_MISSING`; OWNER/ADMIN and permission-boundary checks passed. Supabase project access is still not independently restored/verified, so no MEMBER invite retry or role mutation.
- Migration verification workflow: repeated old failures remain historical. Current corrected workflow needs a new run and full job logs before PASS.
- Existing historical failed Runs remain in GitHub history; remediation is assessed using new runs only.

### Current safety state
- Production migration / migration-history repair: HOLD.
- MEMBER invitation / login activation: HOLD.
- Referral reward processor: HOLD until the two required secrets are correctly configured and endpoint/auth are verified.
- Android dual-mode feature: build pending and physical-device acceptance still required.


### CI remediation verification — ২ ডিসেম্বর ২০২৬, ১১:২৭ UTC
- Android APK Run `46871095324`: **SUCCESS**; all job steps passed, including `Build installable debug APK` and `Upload APK artifact`. URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46871095324
- Android PR validation Run `46871147014`: **SUCCESS**; all job steps passed. URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46871147014
- Corrected migration-safety workflow now parses and executes its static checks. Run `46871147074` is **FAILURE at real readiness validation**, not YAML/job parsing. All preceding static checks passed; `verify-community-live-readiness.py` failed on two genuine source gaps:
  1. Production migration workflow does not yet cover every SQL migration exactly once.
  2. Required Work & Earn job-board, 4,000-project registry and project automation engine migrations are absent from the current `main` / `new-master-world-vip-app` migration directory. They exist on separate draft planning PR #20 branch `planning/4000-automated-project-economy` (40 migrations vs 30 on main). Do not copy/merge those migrations blindly; inspect dependencies and the full draft PR first.
- Migration safety Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46871147074
- This feature branch is still PR #53 against `new-master-world-vip-app`; no PR merge and no Production database change were made.
- Android CI build success proves compilation and artifact upload only; it does not replace physical Realme Android 13 network-mode acceptance testing.


## ২ ডিসেম্বর ২০২৬ — সর্বশেষ পূর্ণ CI / Supabase audit follow-up

### Work & Earn / project automation migration repair
- PR #54, "Restore required Work & Earn and 4,000-project migrations", MERGED to main after both current PR checks passed.
- PR: https://github.com/rakib12301111-droid/master-world-vip/pull/54
- Merge commit: 3c247ad9abd65abde60e1226e0eefefb680b106b.
- The PR restored the Work & Earn job-board, Admin Auto Work control plane, 4,000-project registry, project automation engine, and related read-only worker handlers to the migration inventory.
- It also added disposable runtime tests for Work & Earn wallet settlement/duplicate protection and the global project automation kill switch.
- Post-merge main-branch checks:
  - Migration static safety Run 46876119566: SUCCESS — all 20 static/readiness checks passed, including community readiness and referral static security checks.
  - Disposable PostgreSQL migration/runtime Run 46876119620: SUCCESS — all repository migrations applied and runtime tests completed on isolated disposable databases; no Production DB write.
  - GitHub Pages deployment Run 46876119570: SUCCESS.
  - Pages build/deployment Run 46876118440: SUCCESS.
- PR #54 merge and these CI successes do not imply that Production migrations were applied.

### Current DB Safety Pipeline — Production remains unchanged
- Run 46876119555: FAILURE at migration preview.
- URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46876119555
- Encrypted full logical backup: PASS.
- Decrypt + restore to isolated disposable PostgreSQL: PASS.
- Remote migration history inspection: PASS.
- Migration preview: FAIL — Supabase CLI reports remote migration versions not found in local migrations directory.
- Encrypted backup and non-secret report artifact upload: PASS.
- Cloudflare R2 backup copy: SKIPPED because R2 configuration is not present.
- No db push, migration repair, DDL or Production data modification was run.
- Do not mark DB Safety as PASS while migration preview fails.

### Supabase target split — important
- Legacy project ref: lztbbrzeuyjkuiyzrsxp (the old project used by legacy main workflows and referral processor).
- New clean-rebuild project ref: arjgfuerunsxkonfkord (configured in clean-rebuild-master-world-vip as MASTER-WORLD-VIP-NEW).
- Clean-rebuild migration preview Run 46875283266: SUCCESS, target-guarded, preview-only; apply job was SKIPPED. The log identified a Session Pooler in ap-southeast-2. This is not proof that migrations were applied.
- Clean-rebuild OWNER/ADMIN/MEMBER Auth provisioning Run 46874617026: SUCCESS against the new project. Logs show exact MEMBER Auth UUID lookup, MEMBER user_roles mapping, OWNER/ADMIN/MEMBER role rows, and database permission boundary all verified. Password-based sign-in and deployed role-gate Edge Function remain separate outstanding checks; login must stay disabled.
- Supabase management connector still returns Permission Denied for project reads. GitHub Actions workflows have working database credentials for specific targets, but those targets must not be conflated.
- Read-only database audit Run 46876119714: SUCCESS against the legacy SUPABASE_DB_URL target. Its report showed an empty supabase_migrations.schema_migrations table and only the legacy public profiles, update_events, update_modules, and update_releases tables. This audit made no changes. It must not be used as evidence about the new clean-rebuild project.

### Referral Rewards — missing HTTP secrets bypassed safely; processor still absent
- The new branch workflow fix/referral-db-cron-processor-20261202 replaces the old HTTP SUPABASE_URL + REFERRAL_CRON_SECRET requirement with a project-bound PostgreSQL Session Pooler secret SUPABASE_DB_URL, serial execution, and read-only function/privilege preflight. It does not invoke the processor on push.
- This is a safer alternative to storing the old HTTP secrets, and the workflow verified the supplied Session Pooler URI targets the legacy project ref lztbbrzeuyjkuiyzrsxp.
- Live preflight Run 46876443623: FAILURE, because public.process_eligible_referrals() does not exist on that target; reward processing was skipped.
- The branch static verifier originally had an incorrect literal-host assertion. Fixed it to verify the dynamic expected project ref safely in commit 028901cc47b05b3ab9fce525083b26ec249973c6.
- Static migration safety Run 46876449724: SUCCESS after that correction.
- The function still requires its reviewed referral migration(s) to be applied to the intended project through the guarded migration process. No referral credit was processed.
- The new clean-rebuild branch currently does not contain the referral migrations or referral workflow; do not point legacy referral credentials at the new project without a deliberate migration/architecture decision.

### Other latest workflow results
- Historical failures remain in Actions history and should not be confused with current head checks.
- Latest current-main migration static verification, disposable full migration/runtime test, and GitHub Pages deployment all pass.
- Latest current-main DB Safety pipeline remains failed only at remote/local migration preview; backup/restore gates passed.
- The referral live preflight remains failed due to missing database function, not missing SUPABASE_URL/REFERRAL_CRON_SECRET in the new DB-based workflow.
- APK build Run 46871095324 remains SUCCESS from the earlier feature branch; this is compilation/artifact evidence, not physical-device acceptance.

### Current safety gates / next exact work
1. Preserve PR #54 merge commit and do not redo its successful disposable tests unless source changes.
2. Reconcile exact remote migration versions for the new project arjgfuerunsxkonfkord against the clean-rebuild branch's local migrations. Do not repair history by guessing.
3. Decide whether referral rewards belong on legacy lztbbrzeuyjkuiyzrsxp or are to be ported into the new project. If legacy remains the target, stage and test the missing referral function migration, then require backup/restore + preview + exact owner approval before applying.
4. Deploy/test the new project's role-gate Edge Function and perform interactive OWNER/ADMIN/MEMBER positive/negative sign-in tests after email invitation acceptance. Until then keep login disabled.
5. Configure Cloudflare R2 only if long-term encrypted backup replication is required; current R2 copy was skipped.
6. Do not activate referral rewards, Member payouts, or Production migrations until the matching target and all gates are proven.


### Exact remote-only migration evidence — DB Safety Run 46876119555
- The protected backup workflow targets the new project ref arjgfuerunsxkonfkord through NEW_SUPABASE_DB_URL (Session Pooler host aws-1-ap-southeast-2.pooler.supabase.com, port 5432).
- Read-only migration list shows the remote-only versions 20261130120000 and 20261201090000; no matching local migration files exist in main or the inspected clean-rebuild branch.
- Supabase CLI dry-run failed with: "Remote migration versions not found in local migrations directory."
- CLI suggested migration repair, but this was deliberately NOT run. Exact SQL/source for those remote versions has not been recovered, so no repair, fake placeholder migration, or Production apply is allowed.
- The encrypted backup and isolated restore were successful before the dry-run failure.

### Referral static/live split — follow-up
- Commit 028901cc47b05b3ab9fce525083b26ec249973c6 corrected a false-negative static assertion about a dynamically constructed Session Pooler username.
- Run 46876449724 now passes all static migration/readiness checks, including referral static checks.
- Run 46876443623 still correctly fails its live read-only preflight because public.process_eligible_referrals() is absent on the legacy target. Processor invocation was skipped; no rewards were credited.
- Missing legacy HTTP secrets SUPABASE_URL and REFERRAL_CRON_SECRET are no longer required by the new DB-Session-Pooler workflow on that feature branch. The existing SUPABASE_DB_URL was verified against the legacy project ref. Do not describe this as a completed live processor.


## 2026-12-02 — বিকল্প সমাধান ও চারটি রান পুনরায় যাচাই

### Migration Verification — SUCCESS
- PR #54 merged: https://github.com/rakib12301111-droid/master-world-vip/pull/54
- Merge commit: `3c247ad9abd65abde60e1226e0eefefb680b106b`
- Missing Work & Earn / Admin Auto Work / 4,000-project registry / worker safety migration chain and disposable tests restored.
- Main-branch migration validation Run `46876119620`: SUCCESS. Disposable PostgreSQL-এ 40টি migration fresh ও legacy-schema fixture—দুই জায়গাতেই apply/test হয়েছে.
- Static migration safety Run `46876119566`: SUCCESS.
- এটি disposable CI validation; Production migration apply নয়.

### DB Safety Pipeline — SUCCESS
- Workflow fix commit: `990dd6e88243f3e1be01e5e884e971ba30f34667`
- Root cause: backup workflow `NEW_SUPABASE_DB_URL` দিয়ে নতুন project `arjgfuerunsxkonfkord` backup করছিল, কিন্তু main branch-এর legacy migration folder দিয়ে preview করছিল. ফলে remote-only versions `20261130120000` এবং `20261201090000` পাওয়া যাচ্ছিল না.
- Fix: backup/restore workflow-তে `clean-rebuild-master-world-vip` branch-এর matching migration source checkout করে migration list ও dry-run preview চালানো হয়.
- Run `46876785611`: SUCCESS. Encrypted backup, disposable restore, table-count/row-count match, remote migration history এবং matching migration dry-run সব সফল.
- Preview-তে শুধু `20261201120000_customer_order_worker_wallet.sql` pending দেখিয়েছে.
- Dedicated new-project preview Run `46875283266`: SUCCESS; disposable Auth/RLS test SUCCESS; exact production apply job SKIPPED.
- কোনো Production migration apply করা হয়নি. Cloudflare R2 copy এখনও skipped, কারণ R2 secrets configured নেই.

### Auth Provisioning — SUCCESS (role mapping)
- Workflow fix commit: `3e527f3df37c5bf13f1f4f47f293e6103683b285`
- Run `46874617026`: SUCCESS.
- Read-only verification output: `OWNER|OK`, `ADMIN|OK`, `MEMBER|OK`, `PERMISSION_CHECK|PASS`.
- MEMBER-এর exact Auth UUID role mapping এখন database-এ verified.
- সীমা: Password-based end-to-end login এখনও verified নয়. Invitees-কে email invitation accept করে password set করতে হবে; Role Gate Edge Function deploy ও live positive/negative permission tests না হওয়া পর্যন্ত app login release flag disabled থাকবে.

### Referral Rewards — NOT READY; নিরাপদ বিকল্প নির্ধারিত
- পুরনো GitHub HTTP workflow-এর `SUPABASE_URL` / `REFERRAL_CRON_SECRET` অনুপস্থিত ছিল.
- বিকল্প হিসেবে project-bound DB Session Pooler দিয়ে read-only preflight চালানো হয় (PR #55 push run `46876103861`). URI target validation সফল, কিন্তু target legacy project `lztbbrzeuyjkuiyzrsxp`-এ `public.process_eligible_referrals()` function নেই.
- PR #55 closed without merge: https://github.com/rakib12301111-droid/master-world-vip/pull/55. কোনো reward process হয়নি.
- Active clean-rebuild project-এর schema আলাদা: `public.user_roles` uppercase OWNER/ADMIN/MEMBER, `profiles.user_id`, নতুন `wallet_ledger` ও `admin_profit_ledger`. Legacy referral migrations unchanged অবস্থায় এই project-এ চালানো যাবে না.
- পরবর্তী নিরাপদ সমাধান: Referral Rewards-কে clean-rebuild schema-র জন্য নতুন migration + disposable runtime test দিয়ে port করতে হবে; rewards default disabled থাকবে এবং confirmed funding/Owner approval ছাড়া কোনো credit হবে না. তারপর নতুন project-এর DB-backed scheduled processor যুক্ত করতে হবে.
- পুরনো project-এ referral migration apply বা remote migration history repair করা হয়নি.

### বর্তমান নিরাপত্তা গেট
- Production migration: NOT APPLIED.
- Auth login release: HOLD.
- Referral reward processing: HOLD until new-project implementation and tests.
- Historical failed runs GitHub history-তে থাকবে; উপরের নতুন successful runs-ই বর্তমান সংশোধিত checks-এর evidence.


## 2026-12-02 — Clean Rebuild Referral + Role Gate update (PR #56)

### Referral Rewards — implementation and disposable verification PASS; production HOLD
- Added and merged PR #56 into `clean-rebuild-master-world-vip`:
  https://github.com/rakib12301111-droid/master-world-vip/pull/56
- Merge commit: `9191d0c09f240c9acb05c5bbc87171f717d6db57`.
- New migration: `supabase/migrations/20261202100000_clean_rebuild_referral_rewards.sql`.
- New runtime test: `supabase/tests/clean-rebuild-referral-runtime.sql`.
- New workflow: `.github/workflows/clean-rebuild-referral-disposable.yml`.
- Referral schema is specifically for clean-rebuild project `arjgfuerunsxkonfkord`; it uses `user_roles.role`, `profiles.user_id`, and the existing append-only `wallet_ledger`. It must NOT be run on legacy project `lztbbrzeuyjkuiyzrsxp`.
- Eligibility: Auth email confirmed, account age at least 24 hours, not banned, completed display-name profile, and referred user mapped as MEMBER. Referral attribution comes from Auth signup metadata and rejects self-referral.
- Rewards default OFF. A verified OWNER must enable after at least BDT 100 confirmed referral funding exists. Processor is service_role-only, serialized, and idempotent; it credits BDT 50 to the direct Member and BDT 50 to the single OWNER from confirmed funding only.
- Disposable PostgreSQL runtime Run `46878934882`: SUCCESS. Tests cover attribution, 24-hour eligibility, profile/email checks, no reward without funding, Owner enable gate, grants, and exactly-once Member + Owner ledger credits.
- Same disposable referral workflow on merged clean branch Run `46879124556`: SUCCESS.
- No real funds or live wallet were touched; rewards remain disabled until migration is explicitly applied and confirmed funding is supplied.

### New-project migration preview — SUCCESS, no apply
- Run `46879124626`: SUCCESS. Target-guarded preview and disposable migration/RLS tests passed; production apply job was SKIPPED.
- Read-only migration history Run `46879124616`: SUCCESS. It confirms the new project already has versions `20261130120000` and `20261201090000`.
- Exact pending migration set on `arjgfuerunsxkonfkord` is now:
  1. `20261201120000_customer_order_worker_wallet.sql`
  2. `20261202100000_clean_rebuild_referral_rewards.sql`
- Dry-run listed exactly those two files. No Production DDL or data changes were made.
- Do not create an approval marker or apply these migrations until the Owner explicitly supplies `APPLY-MASTER-WORLD-VIP-MIGRATIONS` as an approval, not merely as quoted instructions.

### Interactive Login / Role Gate — still HOLD
- Added target-guarded deployment workflow `.github/workflows/deploy-role-gate.yml` in PR #56.
- Deployment Run `46879124922`: FAILURE at the pre-deploy check because GitHub Actions secret `NEW_SUPABASE_ACCESS_TOKEN` is absent. Supabase CLI was not run; no Edge Function deployment was attempted.
- Existing Supabase management connector still returns Permission Denied. Do not substitute legacy project's token/credentials for the new project.
- OWNER/ADMIN/MEMBER role mapping and database permission tests remain successful from Run `46874617026`, and source/disposable security checks from PR #56 passed.
- Password-based interactive sign-in and live positive/negative Role Gate tests are NOT verified. Keep app login release disabled.
- Next access step: add a fresh, new-project-scoped Supabase Access Token to GitHub repository Actions secret named exactly `NEW_SUPABASE_ACCESS_TOKEN`, or reauthorize the Supabase management connection for project `arjgfuerunsxkonfkord`. Never paste the token in chat. Then rerun the guarded role-gate deployment and read-only deployment audit; afterward run real sign-in/permission tests.

### Current release gates
- Referral source + disposable runtime: PASS.
- New-project migration preview + disposable validation: PASS.
- Production migration apply: HOLD — two migrations pending; explicit Owner approval required.
- Referral real wallet credits: HOLD — migration not applied; rewards disabled; no confirmed funds posted.
- Role Gate Edge Function deployment: HOLD — `NEW_SUPABASE_ACCESS_TOKEN` missing.
- Interactive OWNER/ADMIN/MEMBER password login: HOLD — not yet tested.
- Legacy Supabase project remains separate; no cross-project migration or referral write is permitted.


## 2026-12-02 — Latest failed-run triage and no-repeat plan

### Scope and method
- Reviewed the latest 100 Actions runs returned by GitHub (latest run timestamps through 2026-12-02 12:17 UTC), plus the current Role Gate workflow YAML and failed job step results.
- Historical failed/cancelled attempts are retained in GitHub Actions history; they are not automatically current blockers and cannot be deleted by a code fix.
- Do not rerun a test merely to make the Actions page look green. Re-run only after the input, credential, target, or source defect is corrected.

### Failures superseded by later successful evidence
- DB Safety Pipeline Run `46876119555` failed at remote/local migration preview. Matching clean-rebuild migration source was then selected by fix commit `990dd6e88243f3e1be01e5e884e971ba30f34667`; corrected Run `46876785611` is SUCCESS for encrypted backup, isolated restore, history inspection, and matching-source dry-run. No Production migration was applied.
- Early Work & Earn / migration draft runs on `fix/required-work-earn-migrations-20261202` failed while the migration set was incomplete or being corrected. PR #54 was subsequently merged to main; main static safety Run `46876119566` and disposable PostgreSQL validation Run `46876119620` are SUCCESS. These successful checks are the current evidence; do not repeat them without a source change.
- Feature-branch readiness Run `46871147074` failed because required Work & Earn / 4,000-project migrations were absent from that branch. PR #54 restored the migration chain to main; use the later main-branch successful evidence above.
- First referral disposable attempt Run `46878700405` failed during implementation iteration. Corrected branch Run `46878934882` and merged clean-branch Run `46879124556` are SUCCESS. Do not repeat the disposable test absent source changes.
- Android APK failure Run `46729840999` is historical; later APK build Run `46871095324` succeeded and uploaded an installable debug APK. This proves build/artifact only, not physical Realme device acceptance.
- Cancelled Pages runs are superseded by later successful Pages runs; they are not application failures.

### Failures that remain meaningful / separate
- Role Gate deploy Run `46879124922` is the current actionable blocker. Its only job failed at step 3, “Verify deployment target and secret availability”; steps to install Supabase CLI, deploy the Edge Function, and verify its listing were SKIPPED. The current workflow maps `secrets.NEW_SUPABASE_ACCESS_TOKEN` to `SUPABASE_ACCESS_TOKEN` and correctly exits before deployment when empty. No deployment was attempted.
- GitHub Actions secret values and secret-presence metadata are not exposed by the available GitHub read connector. Therefore this audit cannot independently confirm whether the repository secret exists, whether it is an Environment/Organization secret, or whether it is scoped to this workflow. Do not claim it is configured. Workflow has no `environment:` declaration; an Environment-only secret will not be injected unless the workflow is deliberately changed to use that environment.
- Referral live preflight Run `46876443623` failed because `public.process_eligible_referrals()` was absent on the legacy target `lztbbrzeuyjkuiyzrsxp`. New clean-rebuild referral source and disposable tests pass on isolated PostgreSQL, but the two new-project migrations remain pending and no live referral wallet credit or production processor run is authorized. Never mix the legacy and clean-rebuild targets.
- Old legacy DB Safety Run `46876119555` is superseded by the corrected new-project DB Safety Run `46876785611`; keep the project-specific distinction in all future reports.

### Exact next actions
1. Owner adds or confirms a fresh token for clean-rebuild project `arjgfuerunsxkonfkord` as a GitHub **repository Actions secret** named exactly `NEW_SUPABASE_ACCESS_TOKEN`. Do not paste the token into ChatGPT or logs. If already present, check it is not Environment-only or Organization-only without repository access.
2. After the Owner confirms the secret was saved, dispatch `.github/workflows/deploy-role-gate.yml` on branch `clean-rebuild-master-world-vip`. Require logs showing token availability without printing the token, successful function deploy, and read-only API listing containing `role-gate`.
3. Only after deployment evidence, perform actual OWNER / ADMIN / MEMBER password sign-in and positive + cross-role negative permission tests. Keep login disabled until all pass.
4. Do not apply the two pending migrations, change referral/wallet balances, run reward processing, or enable login without the existing safety gates and explicit approvals.
5. Do not rerun the successful role-mapping, disposable referral, disposable migration, migration preview, or DB Safety checks unless their inputs/source/credentials have changed.

### Current honest status
- Main-branch migration static and disposable checks: PASS.
- New-project encrypted DB backup + isolated restore + matching-source dry-run: PASS (no Production apply).
- OWNER / ADMIN / MEMBER database role mapping and DB permission boundary: PASS; interactive password login not proven.
- Referral implementation + isolated disposable runtime: PASS; live Production migration/credits/processor: HOLD.
- Role Gate deployment: BLOCKED before deploy by unavailable/empty `NEW_SUPABASE_ACCESS_TOKEN` in the workflow environment.
- Interactive login release: HOLD / disabled.
- Production migrations and wallet changes: NOT APPLIED / NOT AUTHORIZED.


## 2026-12-02 — GitHub Pages post-handover deployment verification

- The two Pages runs previously marked in-progress are now complete and independently checked at job/step level.
- Deploy workflow Run `46880523598`: SUCCESS. Build, upload, deploy, and “Verify live GitHub Pages release” all completed successfully.
- GitHub Pages build workflow Run `46880520888`: SUCCESS. Jekyll build, artifact upload, and deployment completed successfully.
- These results verify the updated repository site was built and published. They do NOT verify Supabase Role Gate deployment, password login, or production database migrations.
- No production migration, referral wallet credit, wallet mutation, or login release was performed.
- Remaining blocker is still the new-project Actions credential: `NEW_SUPABASE_ACCESS_TOKEN`. GitHub connector does not support reading or writing repository secrets. Owner must add/confirm it in Repository Settings → Secrets and variables → Actions; never send its value in chat. After that, dispatch the guarded Role Gate workflow and verify deployment listing before live sign-in tests.


## 2026-12-02 — Role Gate deployment retry: token-format blocker

- Owner-provided GitHub Settings screenshot shows `NEW_SUPABASE_ACCESS_TOKEN` listed under **Repository secrets** with Last updated “now”. This verifies the secret name is present in the UI, but does not expose or verify its value.
- Retried the previously failed deploy job in workflow run `46879124922`; retry job ID `143461697454`.
- Target guard passed: workflow checked `supabase/config.toml` against clean-rebuild project ref `arjgfuerunsxkonfkord`.
- Supabase CLI setup resolved `supabase/setup-cli@v3` to CLI version `3.5.0`.
- Deployment failed at `supabase functions deploy role-gate --project-ref "$PROJECT_REF" --use-api` with: `Invalid access token format. Must be like sbp_0102...1920.`
- Therefore the CLI rejected the supplied token format before calling the deploy API. No Edge Function deployment was completed; read-only function-listing step did not run.
- Do not infer that the token is expired or that the project ref is wrong. The current evidence establishes a token-format/CLI compatibility blocker, not successful authentication.
- Supabase's current PAT documentation describes scoped tokens (example prefix `sbp_fc`) and recommends narrow permissions; the CLI error shows its accepted legacy-style shape. Do not ask the Owner to paste any token into chat or logs. Before another retry, identify only the token's non-secret prefix/type and choose a supported safe path. If a legacy/full-access token is considered, explain its broader scope and avoid it unless necessary and explicitly accepted.
- Next: resolve token/CLI compatibility without exposing credentials; then rerun deploy, require successful deploy step and read-only function listing of `role-gate`; only afterward perform actual OWNER/ADMIN/MEMBER password sign-in and cross-role permission tests.
- Login release remains disabled. Production migrations, referral processing, and wallet changes remain on HOLD / NOT APPLIED.
- Reference run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46879124922


## 2026-12-02 — Role Gate CLI token-format compatibility update

- Updated `.github/workflows/deploy-role-gate.yml` on branch `clean-rebuild-master-world-vip`.
- Previous workflow used Supabase CLI 3.x and installed CLI `3.5.0`; deployment rejected the dashboard-issued token with `Invalid access token format. Must be like sbp_0102...1920.`
- Supabase CLI issue #6348 documents this exact rejection for newer `sbp_v0_` PATs; fix PR #6360 added acceptance for the new prefix. The post-fix development build is reflected in CLI v4.0.0-next.51. Sources: https://github.com/supabase/cli/issues/6348 and https://coveralls.io/github/supabase/cli?branch=gh-readonly-queue%2Fdevelop%2Fpr-6360-27d265c395b2b163a2f0143e798f540a8cb1eb14
- Workflow now pins `supabase/setup-cli@v3` to CLI `4.0.0-next.51` and prints `supabase --version` before deployment. This is a prerelease CLI pin selected for the sbp_v0 validator fix; reassess stable CLI when the fix is included in a stable release.
- Workflow change commit on `clean-rebuild-master-world-vip`: `574c9db349655094e2c144c0050255c83155b7b9`.
- Branch head was verified at that commit. No new Role Gate run was visible immediately after the commit; the deployment is NOT yet verified. Manually dispatch workflow `.github/workflows/deploy-role-gate.yml` on branch `clean-rebuild-master-world-vip` if push did not trigger it.
- On the next run, require: CLI version step succeeds; deployment command succeeds; read-only Management API function listing contains `role-gate`. Never print the token.
- If CLI installation or deployment still fails, stop and inspect the new log; do not rotate or expose the token without evidence.
- Login release remains disabled. Production migrations, referral processing, and wallet changes remain HOLD / NOT APPLIED.


## 2026-12-02 — Role Gate CLI token validation failure and Management API deployment path

- New manual workflow run: `46882164264`, commit `574c9db349655094e2c144c0050255c83155b7b9`.
- Logs prove CLI `4.0.0-next.51` installed correctly, but `supabase functions deploy` still failed with `Invalid access token format. Must be like sbp_0102...1920.` No function deployment occurred; listing step was skipped.
- Updated `.github/workflows/deploy-role-gate.yml` on `clean-rebuild-master-world-vip` to bypass CLI token parsing and use the official Supabase Management API endpoint `POST /v1/projects/{ref}/functions/deploy?slug=role-gate`.
- New workflow commit: `0bb900381dd4402aae415c4e53ca99c5d43e45e2`.
- Workflow packages only `supabase/functions/role-gate/index.ts`, submits it with metadata `entrypoint_path=index.ts`, `verify_jwt=true`, then requires HTTP 201 and ACTIVE status before running the existing read-only function listing.
- Official API requires fine-grained token permission `edge_functions_write`; the subsequent listing also requires the corresponding read permission. If the new run returns 403/missing_permissions, inspect the exact permission name; do not expose or paste the token.
- The new workflow run was not yet visible in Actions immediately after the commit. If push did not trigger, manually run workflow `.github/workflows/deploy-role-gate.yml` on branch `clean-rebuild-master-world-vip`.
- Login release remains disabled. No production migrations, wallet changes, or referral payout processing were applied.
- Official reference: https://supabase.com/docs/reference/api/v1-deploy-a-function


## 2026-12-02 — Owner Supabase PAT screenshot and Management API 401

- Owner shared the Supabase Access Tokens dashboard. It shows an unexpired token named `MASTER_WORLD_VIP_GITHUB_NEW_2`, displayed prefix `sbp_fcd3c11a391a…`, created about one day earlier and expiring 01 Mar 2027. This confirms the dashboard contains a current scoped Personal Access Token with the expected `sbp_` family prefix; the masked dashboard value does not reveal the complete token.
- Owner's latest Role Gate Management API deployment log returned HTTP 401 with `{"message":"JWT could not be decoded","error":null,"code":null,"missing_permissions":null}`. This is authentication/token decoding failure, not evidence of missing `edge_functions_write` permission; no deploy occurred.
- Verified current `.github/workflows/deploy-role-gate.yml` on `clean-rebuild-master-world-vip`: it reads the GitHub repository Actions secret named exactly `NEW_SUPABASE_ACCESS_TOKEN`, targets project ref `arjgfuerunsxkonfkord`, and calls the official Management API. No workflow secret-name change is needed.
- The dashboard token's display label is not automatically the GitHub secret name. The GitHub secret's value cannot be read by the GitHub connector. Therefore we cannot establish that the complete value currently stored in `NEW_SUPABASE_ACCESS_TOKEN` is the exact full token corresponding to `MASTER_WORLD_VIP_GITHUB_NEW_2`.
- Next safe action: if the complete token value from creation was saved securely, replace/update the GitHub **repository** Actions secret `NEW_SUPABASE_ACCESS_TOKEN` with that exact value. If the complete value is no longer available (the dashboard masks existing tokens), create a fresh scoped PAT, ensure it is authorized for the organization/project containing `arjgfuerunsxkonfkord` and has Edge Functions deploy/write plus function-list/read access, then immediately save its full value as that GitHub repository secret. Never paste the token into chat or logs. Do not grant broad legacy/full-account access just to bypass this error.
- After saving the secret, rerun `.github/workflows/deploy-role-gate.yml` on `clean-rebuild-master-world-vip`. Require deploy HTTP 201 with `role-gate` ACTIVE and the read-only function listing to pass. A later 403 with explicit `missing_permissions` would indicate a scope issue; another 401 indicates the supplied secret value/authentication still needs correction.
- Login remains disabled. No production migrations, wallet changes, or referral payouts were applied.


## 2026-12-02 — Role Gate workflow updated to recognize both PAT secrets

- Owner clarified that the GitHub repository contains both `NEW_SUPABASE_ACCESS_TOKEN` and `SUPABASE_ACCESS_TOKEN`.
- Updated `.github/workflows/deploy-role-gate.yml` on `clean-rebuild-master-world-vip` (commit `c8005e68d20b0223788d74efbb6a7fbce075d1fa`) to read both repository secrets without printing either value.
- Deployment tries `NEW_SUPABASE_ACCESS_TOKEN` first. It tries `SUPABASE_ACCESS_TOKEN` only if Supabase responds specifically with HTTP 401 and `JWT could not be decoded` for the first token. A 403/permission response or any other error stops immediately; no broad retry is performed.
- If deployment succeeds, the workflow carries the accepted token (masked) into the read-only function-list verification step. Target remains the clean rebuild project `arjgfuerunsxkonfkord`; no legacy project ref or database credentials were changed.
- This is a workflow-code update only. It does not prove either GitHub secret contains the expected full PAT, and it does not mean Role Gate is deployed yet. Await the next workflow run and inspect its deploy/listing results.
- Login remains disabled; no production migrations, wallet changes, or referral payouts were applied.


## 2026-12-02 — Role Gate deploy token fallback and raw-source upload fix

- Workflow run `46883602438` (run #4, commit `c8005e68d20b0223788d74efbb6a7fbce075d1fa`) confirmed the dedicated `NEW_SUPABASE_ACCESS_TOKEN` receives HTTP 401 `JWT could not be decoded`, then the separately configured `SUPABASE_ACCESS_TOKEN` passed authentication. The second token reached the deploy handler, which returned HTTP 400 because the endpoint could not find `source/index.ts`.
- Official Supabase Management API guidance describes uploading source files as multipart form data; a Supabase maintainer clarification says the file need not be a ZIP. The previous workflow incorrectly sent a ZIP as the single `file` upload.
- Updated `.github/workflows/deploy-role-gate.yml` on `clean-rebuild-master-world-vip` to upload the staged raw `index.ts` source file as the multipart `file` field. Both token secrets remain supported, with fallback to `SUPABASE_ACCESS_TOKEN` only after the dedicated token returns the exact JWT-decode 401. Commit: `f82d801bfd3bad251e875e974fd732b24252499e`.
- Push should automatically start Role Gate Deploy run #5. Await its result. Required evidence remains HTTP 201 with `role-gate` ACTIVE and `verify_jwt=true`, followed by successful read-only function listing. Do not claim deployed until both pass.
- Login remains disabled; no production migrations, wallet changes, or referral payouts were applied.


## 2026-12-02 — Role Gate successfully deployed and listed (workflow run #5)

- Run `46883745098` on `clean-rebuild-master-world-vip`, commit `f82d801bfd3bad251e875e974fd732b24252499e`, completed SUCCESS.
- `NEW_SUPABASE_ACCESS_TOKEN` was rejected with the previously observed JWT-decode 401; workflow safely fell back to `SUPABASE_ACCESS_TOKEN`, which Supabase accepted for the fixed clean-rebuild project target.
- Corrected multipart upload of raw `index.ts) succeeded. Supabase Management API response passed checks: slug `role-gate`, status `ACTIVE`, `verify_jwt=true`.
- Read-only Supabase function listing independently confirmed `role-gate` exists in the target project.
- This verifies Role Gate deployment and listing only. It does NOT prove OWNER/ADMIN/MEMBER interactive password sign-in or role isolation. Login remains disabled until runtime positive and negative role-permission tests pass. No Production migrations, wallet changes, or referral payouts were applied.
