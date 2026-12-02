🧷 **পিন করা সর্বোচ্চ অগ্রাধিকার নির্দেশ — MASTER WORLD VIP**

প্রকল্প-মালিকের স্থায়ী অনুমতি অনুযায়ী, সহকারী MASTER WORLD VIP-এর **ছোট ও বড়—দুই ধরনের গুরুত্বপূর্ণ কাজই** নিজ দায়িত্বে এগিয়ে নেবে। এর মধ্যে রয়েছে: পূর্ণাঙ্গ codebase ও architecture audit; বড় feature/module পরিকল্পনা ও বাস্তবায়ন; প্রয়োজনীয় refactor ও system redesign; database schema/migration source উন্নয়ন; security hardening; performance, reliability ও scalability উন্নয়ন; API/backend/frontend integration; automation ও CI/CD উন্নয়ন; বড় bug/technical debt সমাধান; backup/restore ও disaster-recovery পরিকল্পনা; comprehensive automated/integration/disposable tests; read-only production audit; documentation, release প্রস্তুতি এবং প্রয়োজনীয় GitHub commit ও handover update। কাজকে শুধু ছোটখাটো maintenance-এ সীমাবদ্ধ রাখা যাবে না। প্রতিটি বড় কাজকে নিরাপদ ধাপে ভাগ করে design, implementation, test, review ও ফলাফল যাচাইসহ শেষ পর্যন্ত এগিয়ে নিতে হবে; একই scope-এর routine বা বড় engineering কাজের প্রতিটি ধাপে বারবার অনুমতি চাইবে না। বাস্তব Run/log বা উপযুক্ত test evidence ছাড়া সফল দাবি করবে না। **তবে Production migration apply, live data delete/overwrite, migration-history repair, destructive SQL, billing/payment execution, irreversible account/service change বা external public release/deployment—যে কাজ সরাসরি live user/data/service-এ প্রভাব ফেলতে পারে—সেগুলোর জন্য পৃথক স্পষ্ট অনুমোদন ও বিদ্যমান safety gate বাধ্যতামূলক।** কোনো secret/password/token/OTP/passphrase চাইবে বা handover-এ লিখবে না। **Production-impacting কাজের জন্য প্রয়োজনীয় পৃথক অনুমোদন পাওয়া গেলে, অনুমোদিত সীমার মধ্যে সংশ্লিষ্ট code, SQL migration source, GitHub Actions workflow, configuration ও documentation-এর প্রয়োজনীয় সংশোধন/আপডেট সহকারী নিজেই করবে; ব্যবহারকারীকে হাতে কোড বসানো বা ফাইল সম্পাদনা করতে বলা হবে না। এরপর নিরাপদ preflight, backup/restore readiness, অনুমোদিত execution gate, বাস্তব run/log যাচাই এবং handover update সহ পুরো কাজটি নিজ দায়িত্বে সম্পন্ন করবে। অনুমোদন না পাওয়া পর্যন্ত শুধু read-only analysis, প্রস্তুতি ও non-production validation করা যাবে—কোনো live write/apply/deploy নয়।**

---

# MASTER WORLD VIP — PROJECT HANDOVER
**ফাইল:** `PROJECT_HANDOVER_MASTER_BN.md`  
**সর্বশেষ যাচাই:** ১ ডিসেম্বর ২০২৬  
**Repository:** `rakib12301111-droid/master-world-vip`  
**Default branch:** `main`  
**সক্রিয় Supabase Project Ref:** `arjgfuerunsxkonfkord` (`MASTER-WORLD-VIP-NEW`)  
**Legacy Project Ref (শুধু ঐতিহাসিক রেকর্ড):** `lztbbrzeuyjkuiyzrsxp`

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


---

## ৩০ নভেম্বর ২০২৬ — সর্বশেষ বাধ্যতামূলক সিদ্ধান্ত: পুরোনো বাস্তবায়ন বাতিল, নতুন অ্যাপের জন্য আলাদা নকশা

Owner-এর সর্বশেষ স্পষ্ট নির্দেশ এই ফাইলের আগের কোনো পরিকল্পনার সঙ্গে বিরোধ হলে সেটিকে অগ্রাধিকার দেবে:

1. পুরোনো OWNER/ADMIN/MEMBER login code, auth flow, role tables, policies, RPC, migrations, UI বা backend implementation নতুন অ্যাপে পুনর্ব্যবহার, কপি, patch বা continuation করা যাবে না।
2. পুরোনো project/app-এর কোনো executable অংশ নতুন অ্যাপের ভিত্তি হবে না। পুরোনো বিবরণ এই handover-এ কেবল ইতিহাস, প্রয়োজনীয়তা, ভুল/ব্যর্থতার কারণ ও reference হিসেবে থাকবে; এগুলোকে নতুন design-এর সত্য বা verified feature ধরে নেওয়া যাবে না।
3. নতুন অ্যাপ, নতুন database schema, নতুন auth/role architecture এবং নতুন security policies শূন্য থেকে আলাদাভাবে নকশা ও তৈরি করতে হবে।
4. প্রথম ও একমাত্র সক্রিয় delivery scope: OWNER, ADMIN, MEMBER-এর পৃথক entry/login, secure role assignment, authorization isolation এবং end-to-end verification। এই তিনটি role gate সম্পন্ন ও প্রমাণিত না হওয়া পর্যন্ত Auto Work, wallet, payment, referral, earning, customer portal বা অন্য কোনো feature শুরু করা যাবে না।
5. পুরোনো implementation-এর ব্যর্থতা থেকে শিক্ষা নেওয়া যাবে (যেমন role mismatch, schema/RPC mismatch, staging access, test evidence অনুপস্থিতি), কিন্তু পুরোনো code/configuration অনুলিপি করা যাবে না। নতুন architecture-এ প্রতিটি সিদ্ধান্ত নতুন করে যাচাই করতে হবে।
6. “নিখুঁত” বা “সম্পূর্ণ” বলে দাবি করা যাবে না শুধু code লেখা বা UI দেখা গেলে। প্রতিটি acceptance test-এর বাস্তব evidence, security negative test এবং read-back verification থাকতে হবে। ব্যর্থ হলে একই command/approach অন্ধভাবে পুনরাবৃত্তি নয়—error capture, root-cause analysis, revised approach, retest।
7. পুরোনো handover-এর business/automation requirements archive থাকবে, কিন্তু তিন role-এর gate পাস না হওয়া পর্যন্ত সেগুলো implementation scope নয়। পরবর্তী feature শুরু করার আগে Owner-এর নতুন scope confirmation নিতে হবে।
8. কোনো পুরোনো Supabase project, database, Auth user, repository, branch, website বা storage delete হয়েছে—এমন দাবি করা যাবে না যতক্ষণ না actual delete action সফলভাবে সম্পন্ন ও যাচাই হয়। বর্তমান নথি/commit নিজে কোনো resource delete করে না।

**এই addendum-ই নতুন MASTER WORLD VIP-এর জন্য পুরোনো implementation বিষয়ে সর্বশেষ সিদ্ধান্ত।**


## ৩০ নভেম্বর ২০২৬ — নতুন MASTER WORLD VIP: বাধ্যতামূলক Gmail Role Mapping

Owner স্পষ্টভাবে নিচের তিনটি পৃথক Gmail account-এর Role নির্ধারণ করেছেন। এই mapping অপরিবর্তিত রাখতে হবে; নতুন Project-এর auth ও role setup-এ এগুলোই authoritative account assignment:

- **OWNER:** `r94043908@gmail.com`
- **ADMIN:** `rakib12301111@gmail.com`
- **MEMBER:** `r01609066610@gmail.com`

### বাধ্যতামূলক নিরাপত্তা ও acceptance criteria
1. তিনটি Gmail-কে তিনটি পৃথক Auth account হিসেবে তৈরি/আমন্ত্রণ করতে হবে; একই account-এ একাধিক role নয়।
2. কোনো password, OTP, recovery code বা secret chat/handover-এ চাওয়া বা সংরক্ষণ করা যাবে না। প্রত্যেক account owner নিজে secure invitation/verification flow দিয়ে account activate করবেন।
3. OWNER role কেবল নিরাপদ operator-side bootstrap/verified Auth UUID-এর মাধ্যমে দিতে হবে; public signup বা browser client দিয়ে OWNER তৈরি/role escalation করা যাবে না।
4. ADMIN ও MEMBER-কে নির্ধারিত Role অনুযায়ী assign করতে হবে; client-side self-role change নিষিদ্ধ থাকবে।
5. তিনটি account দিয়ে পৃথক session-এ login test করতে হবে এবং positive ও negative authorization test চালাতে হবে—যাতে OWNER-only action ADMIN/MEMBER করতে না পারে এবং ADMIN-only action MEMBER করতে না পারে।
6. প্রত্যেক account-এর Auth identity, assigned role, login result ও permission test evidence যাচাই করে handover-এ নথিভুক্ত করতে হবে; কোনো test না হলে PASS বলা যাবে না।
7. পুরোনো Production ও Staging Project-এ কোনো পরিবর্তন নয়। নতুন clean MASTER WORLD VIP Project/Backend-এই কাজ হবে।
8. নতুন Supabase Project তৈরি এখনো blocked: সংযুক্ত Organization-এ Free Plan-এর ২টি Active Project limit পূর্ণ; আলাদা Organization প্রয়োজন। এই mapping নির্ধারণ Project তৈরি বা Auth account তৈরি হওয়ার প্রমাণ নয়।

**বর্তমান অবস্থা:** Gmail-to-role mapping Owner-confirmed; নতুন Project/Backend এখনো তৈরি হয়নি; Auth account creation 0/3; পৃথক login ও permission verification 0/3। পরবর্তী blocker: আলাদা Supabase Organization তৈরি/সংযোগ এবং নতুন Project provisioning।


## ৩০ নভেম্বর ২০২৬ — নতুন MASTER WORLD VIP Project provisioned

Owner-এর নতুন build নির্দেশ অনুযায়ী Supabase Dashboard-এ একটি নতুন Organization ও Project তৈরি হয়েছে বলে Owner-এর দেওয়া Dashboard screenshot-এ দেখা গেছে।

### নতুন Supabase Project
- Organization: `MASTER-WORLD-VIP-NEW` (Free)
- Dashboard project display name: `rakib12301111-droid's Project` (Owner পরবর্তী ধাপে নাম `MASTER-WORLD-VIP-NEW` করতে চাইলে সেটি আলাদাভাবে rename করতে হবে; বর্তমান screenshot-এ display name এইটিই)
- Project ref: `arjgfuerunsxkonfkord`
- Project URL: `https://arjgfuerunsxkonfkord.supabase.co`
- Dashboard status: `Healthy`
- Compute: `nano`
- GitHub: No repository connected
- Last migration: No migrations
- Last backup: No backups
- Requests/traffic: screenshot-এ 0
- Owner screenshot-এ নতুন Project-এর dashboard দেখা গেছে; Supabase connector-এর `get_project` call দুইটি সংযুক্ত account দিয়েই Permission Denied দিয়েছে। তাই connector-side independent read-back এখনো হয়নি।

### নতুন build-এর নির্ধারিত delivery sequence
1. নতুন Supabase Project-এর সঙ্গে GitHub integration সংযোগ এবং repository/branch নির্ধারণ।
2. নতুন করে database architecture design ও review; পুরোনো role/auth schema বা migration copy করা যাবে না।
3. OWNER, ADMIN, MEMBER-এর পৃথক Auth identity, server-side role assignment, RLS এবং authorization tests।
4. তিন role-এর login ও positive/negative permission tests 3/3 PASS হওয়ার পরেই 24/7 Background Worker, Customer Order/Assignment, payment verification, earning/wallet/ledger ও related automation scope শুরু হবে।

### এখনকার বাধা ও নিরাপত্তা সীমা
- Supabase Dashboard screenshot-এ GitHub repository connected নয়।
- Supabase connector project read permission: Permission Denied; তাই connector দিয়ে schema inspection, SQL changes, Auth setup বা verification করা হয়নি।
- GitHub integration connection এখনো সম্পন্ন নয়।
- নতুন Project-এ কোনো schema/migration, Auth account, login, role permission, worker বা customer order feature তৈরি/পরীক্ষা করা হয়েছে—এমন প্রমাণ নেই।
- Gmail role mapping আগের authoritative section-এ সংরক্ষিত; সেটি পরিবর্তিত হয়নি।
- Production project `lztbbrzeuyjkuiyzrsxp`-এ কোনো পরিবর্তন করা হয়নি।

**Current status:** নতুন Supabase Project dashboard-এ Healthy; GitHub integration pending; database architecture pending; Auth/role implementation 0/3; login/permission verification 0/3; worker/order automation not started.


## ৩০ নভেম্বর ২০২৬ — বিশ্বব্যাপী বৃহৎ পরিসরের গ্রাহক ও প্রজেক্ট প্ল্যাটফর্ম: Owner-এর দীর্ঘমেয়াদি লক্ষ্য

Owner নিশ্চিত করেছেন যে নতুন MASTER WORLD VIP-এর দীর্ঘমেয়াদি লক্ষ্য কোনো সীমিত কয়েকটি task/module-এ আটকে থাকা নয়। পুরোনো প্রকল্পের প্রাসঙ্গিক business/system requirements-ও নতুন architecture পরিকল্পনায় reference হিসেবে থাকবে; তবে পুরোনো executable implementation কপি বা পুনর্ব্যবহার করা যাবে না।

### লক্ষ্যভিত্তিক পরিসর
- **গ্রাহক সক্ষমতার লক্ষ্য:** ৯০ কোটিরও বেশি (৯০০,০০০,০০০+) গ্রাহক সমর্থনের উপযোগী architecture।
- **প্রজেক্ট সক্ষমতার লক্ষ্য:** ৫০ কোটি (৫০০,০০০,০০০+) বা তার বেশি project/order/work item catalog ও lifecycle পরিচালনার দীর্ঘমেয়াদি লক্ষ্য।
- **২৪/৭ Automatic System:** গ্রাহকের order intake, validation, classification, routing/assignment, worker execution, progress/status, completion verification এবং উপযুক্ত audit trail স্বয়ংক্রিয়ভাবে পরিচালনার লক্ষ্য।
- **বিস্তৃত কাজের পরিসর:** ভবিষ্যতে বিভিন্ন শিল্প ও দেশের প্রকৃত customer project/order গ্রহণের উপযোগী extensible catalog; কেবল পাঁচটি বা অন্য কোনো ছোট fixed সংখ্যার task-এ সীমাবদ্ধ নয়।
- **বিশ্বব্যাপী সম্প্রসারণ:** বহু অঞ্চল, ভাষা, currency, tenant/customer এবং উচ্চ concurrency সামলানোর উপযোগী ধাপে ধাপে scale-out architecture।

### বাস্তবায়নের সীমা ও সতর্কতা
1. উপরোক্ত ৯০ কোটি গ্রাহক ও ৫০ কোটি project হলো Owner-এর দীর্ঘমেয়াদি capacity/scale target—বর্তমান সক্রিয় গ্রাহক, live order, deployed worker বা ইতিমধ্যে অর্জিত capacity নয়।
2. এই scale বাস্তবে অর্জনের আগে workload model, data partitioning/sharding, indexing, queue/event architecture, idempotent workers, tenant isolation, rate limiting, abuse/fraud controls, observability, disaster recovery, regional deployment, load/stress testing, capacity planning এবং সম্পূর্ণ infrastructure cost model তৈরি ও যাচাই করতে হবে।
3. Free/nano environment-এ এই পরিসরের live workload চালানো সম্ভব—এমন দাবি করা যাবে না। প্রথমে নিরাপদ MVP, পরে পরিমাপ-ভিত্তিক staged scaling; প্রয়োজনমতো অনুমোদিত paid infrastructure।
4. **বর্তমান delivery gate অপরিবর্তিত:** প্রথমে নতুন Project-এ OWNER, ADMIN, MEMBER-এর পৃথক login ও secure authorization end-to-end test 3/3 PASS করতে হবে। তার আগে Worker, Customer Order, wallet, payment বা earning implementation শুরু নয়।
5. Role gate পাসের পর Owner-এর সঙ্গে বিস্তারিত scope ও infrastructure plan নিশ্চিত করে 24/7 worker এবং customer order platform ধাপে ধাপে তৈরি হবে। বাস্তব integration, load test ও operational evidence ছাড়া কোনো scale claim PASS বলা যাবে না।
6. পুরোনো system-এর requirements/নীতিমালা archive থেকে বিবেচনা করা যাবে; কিন্তু পুরোনো code, schema, policies, migrations বা authentication implementation নতুন app-এ reuse/continue করা যাবে না—আগের নতুন করে তৈরির নির্দেশই কার্যকর থাকবে।

**Current status:** এই section-এ long-term scale vision নথিভুক্ত হয়েছে মাত্র। নতুন Project-এর GitHub integration, database architecture এবং OWNER/ADMIN/MEMBER implementation এখনো pending; 24/7 worker ও customer order system এখনো শুরু হয়নি।


## ৩০ নভেম্বর ২০২৬ — Clean rebuild branch ও নতুন ফাইল কাঠামো

Owner-এর নির্দেশ অনুযায়ী পুরোনো application implementation-এর বদলে clean rebuild branch তৈরি করা হয়েছে। পুরোনো ইতিহাস সংরক্ষণের জন্য এই handover ফাইলটি রাখা হয়েছে; পুরোনো executable code/UI/SQL/workflow নতুন branch-এর tree-তে রাখা হবে না।

- নতুন branch: `clean-rebuild-master-world-vip`
- Base/archive source branch: `new-master-world-vip-app`
- এই branch-এর উদ্দেশ্য: নতুন app-এর clean source tree; পুরোনো branch/history archive reference হিসেবে থাকবে।
- সংরক্ষিত handover: `PROJECT_HANDOVER_MASTER_BN.md`
- নতুন ফাইল: `README.md`, `database/001_core_schema.sql`, `app/owner/index.html`, `app/admin/index.html`, `app/member/index.html`, `app/auth/password-recovery.html`, `tests/role-acceptance.md`।
- SQL হলো নতুন architecture-এর reviewed draft/source; Supabase connector permission denied থাকায় এটি নতুন Project-এ apply বা test করা হয়নি।
- OWNER/ADMIN/MEMBER HTML হলো পৃথক UI entry scaffold; বাস্তব Supabase Auth সংযোগ, session enforcement ও authorization এখনো implement/test হয়নি।
- Password recovery page হলো UI scaffold; email delivery, token validation ও secure reset এখনো backend-এ configure/test হয়নি।
- তিন role-এর Auth account creation: 0/3 verified; login/permission tests: 0/3.
- GitHub repository-কে Supabase Dashboard-এর সঙ্গে connect করা এখনো pending।
- 24/7 worker ও customer order system এখনো শুরু হয়নি; role gate 3/3 PASS হওয়ার পর শুরু হবে।
- কোনো Supabase Project, production database, Auth user, secret, GitHub repository বা পুরোনো branch delete করা হয়নি। Clean rebuild branch-এ পুরোনো tracked app files অন্তর্ভুক্ত করা হয়নি; মূল branch ও Git history অক্ষত।
- এই branch তৈরি/ফাইল commit করা GitHub কাজ; এটি Supabase integration বা live deployment-এর প্রমাণ নয়।

**পরবর্তী blocker:** Supabase connector-এর permission পুনরুদ্ধার/নতুন Project access; তারপর SQL source review, disposable validation, Auth integration ও 3-role acceptance tests. Production project `lztbbrzeuyjkuiyzrsxp` অপরিবর্তিত রাখতে হবে।


## ৩০ নভেম্বর ২০২৬ — Supabase integration ও role-gate কাজের অগ্রগতি

### বর্তমান যাচাই
- নতুন Supabase Project ref: `arjgfuerunsxkonfkord`; URL: `https://arjgfuerunsxkonfkord.supabase.co` (Owner-provided dashboard evidence অনুযায়ী পূর্বে Healthy ছিল)।
- Supabase connector-এর দুই সংযুক্ত account-এ `list_projects` খালি ফল দিয়েছে এবং `get_project` Permission Denied দিয়েছে। তাই এই session-এ নতুন Project read-back, SQL apply, Auth user invite/create, Auth settings বা permission verification করা সম্ভব হয়নি।
- GitHub-এর clean rebuild branch: `clean-rebuild-master-world-vip`। GitHub source files read-back verified।
- Supabase GitHub integration এখনো connected বলে কোনো evidence নেই। Repository connect অবশ্যই Supabase Dashboard-এর Project Settings → Integrations → GitHub Integration থেকে Authorize GitHub → repository select → Working directory `.` → Enable integration করতে হবে। Supabase-এর current docs অনুযায়ী GitHub integration সব plan-এ available; production deployment enable করা হলে production branch-এ push/merge migration auto-apply করতে পারে। তাই role-gate verification শেষ না হওয়া পর্যন্ত Deploy to production/automatic production deployment OFF রাখতে হবে।
- Supabase CLI এই execution environment-এ installed নেই; তাই CLI-generated migration file/config এখনো তৈরি হয়নি। SQL draft-কে migration apply হয়েছে বলে গণ্য করা যাবে না।

### নতুন database / Auth / role gate
- `database/001_core_schema.sql`: নতুন schema/RLS draft আছে, কিন্তু migration হিসেবে Supabase project-এ প্রয়োগ হয়নি; security advisor ও disposable database test বাকি।
- OWNER/ADMIN/MEMBER পৃথক UI scaffold আছে; Supabase Auth client integration নেই।
- Password recovery UI scaffold আছে; email delivery, recovery token flow ও password reset test হয়নি।
- তিনটি নির্ধারিত email account-এ Auth identity creation এখনো 0/3 verified।
- Login/authorization positive ও negative tests এখনো 0/3; PASS দাবি করা যাবে না।
- OWNER bootstrap trusted operator-side verified Auth UUID দিয়ে করতে হবে; browser signup দিয়ে OWNER assign করা যাবে না; client-editable user metadata role source নয়।

### ২৪/৭ Worker ও Customer Order
- Role gate 3/3 PASS হওয়ার আগে worker/order/payment/wallet/earning implementation শুরু হবে না।
- Worker/queue/order implementation এবং বাস্তব end-to-end tests pending।

### পরবর্তী বাধ্যতামূলক blocker
1. Owner Supabase Dashboard-এ Project Settings → Integrations → GitHub Integration থেকে GitHub authorize করে repository connect করবেন; working directory `.` রাখবেন; automatic production deploy OFF রাখবেন।
2. ChatGPT Supabase connector re-authorize/reconnect করতে হবে, যাতে project `arjgfuerunsxkonfkord` read access পাওয়া যায়। বর্তমান connector account project list-এ এই project দেখা যাচ্ছে না।
3. এরপর migration CLI-generated করে disposable validation, security review/advisors, এবং কেবল নতুন project-এ explicit safe apply; production project `lztbbrzeuyjkuiyzrsxp` untouched।
4. তারপর trusted server-side role assignment, secure Auth invites/password recovery, 3 distinct accounts-এর real login ও negative permission tests।
5. 3/3 role gate PASS হলে worker/order system শুরু।

**Status:** GitHub clean-rebuild files committed/read-back verified; Supabase integration pending; database schema draft only; Auth 0/3; login/permission tests 0/3; 24/7 worker/order not started. No live Supabase resource was modified.


## ৩০ নভেম্বর ২০২৬ — Supabase config.toml path correction (GitHub read-back verified)

- Owner প্রথমে GitHub UI-তে `supabase/config.toml` তৈরি করতে গিয়ে UI-র বর্তমান অবস্থানের কারণে ফাইলটি ভুলভাবে `supabase/supabase/config.toml` path-এ commit করেছিলেন।
- GitHub connector দিয়ে branch-এর প্রকৃত tree ও file path যাচাই করে ভুলটি শনাক্ত করা হয়েছে; শুধু screenshot দেখে path সঠিক ধরে নেওয়া হয়নি।
- Correct file created at: `supabase/config.toml`; commit: `0717aca8087e145d50371b690713559fa4787f1c`.
- Incorrect nested file `supabase/supabase/config.toml` removed; commit: `4a7261214f50fbf645ea22c4a811e31e3a2df403`.
- Final GitHub read-back confirms the correct file exists at `supabase/config.toml` with project_id `arjgfuerunsxkonfkord` and the intended TOML contents. The repository-root `supabase/ ` directory listing contains `config.toml` at the correct path.
- The nested `supabase/supabase/` directory may remain as an empty Git tree path only if other tracked content later exists; it must not be used for Supabase CLI files. All future Supabase files belong under repository-root `supabase/` (e.g. `supabase/migrations/`).
- This correction is a GitHub source-path fix only. Supabase GitHub integration is not yet proven connected; config has not been applied by Supabase; no migration or Auth account has been created/applied/tested. Production project `lztbbrzeuyjkuiyzrsxp` remains untouched.

**Next:** verify Supabase Dashboard GitHub Integration access/connection with Working directory `.` and production deployment OFF; then create reviewed, timestamped Auth/RBAC migration source under `supabase/migrations/` and validate before any apply.


## ৩০ নভেম্বর ২০২৬ — Supabase config.toml key audit ও সংশোধন

- Supabase-এর বর্তমান CLI config reference পরীক্ষা করে দেখা গেছে `[db.migrations].enabled` কোনো documented/সমর্থিত config key নয়; `db.migrations`-এর documented setting হলো `schema_paths`। তাই পূর্বের config-এ থাকা `[db.migrations]\nenabled = true` অংশটি সরানো হয়েছে।
- সংশোধিত ফাইল: `supabase/config.toml`; commit: `12ccfe44b9c215a204b66340fd4b333f92e3f1c5`; GitHub read-back-এ সংশোধিত content নিশ্চিত।
- বর্তমানে `project_id`, `api.enabled`, `api.schemas`, `api.extra_search_path`, `api.max_rows`, এবং `db.major_version = 17` আছে। Remote database-এর প্রকৃত major version connector access না থাকায় এখনো read-back করা যায়নি; তাই CLI config validation/remote version match এখনো pending।
- Supabase CLI v3.4.0 (২৪ নভেম্বর ২০২৬) থেকে নতুন `supabase init` সাধারণত `config.jsonc` তৈরি করে; তবে Supabase docs অনুযায়ী বিদ্যমান `config.toml` এখনো সমর্থিত। শুধু এই কারণে TOML-কে JSONC-এ রূপান্তর করা হয়নি।
- Supabase connector-এর উভয় account-এ `list_projects` এখনো empty; নতুন project read access পাওয়া যায়নি। কোনো SQL, migration, Auth user বা live Supabase setting পরিবর্তন করা হয়নি।

**পরবর্তী:** Supabase connector-এ নতুন Project-এর access authorize/reconnect করতে হবে। Access ফিরে এলে remote Postgres version ও project health যাচাই, CLI/config validation, তারপর Supabase CLI দিয়ে migration তৈরি ও disposable validation করতে হবে।


## ৩০ নভেম্বর ২০২৬ — Supabase Config Validation CI যোগ

- নতুন workflow: `.github/workflows/supabase-config-validation.yml`।
- Commit: `2b7e61ff35e772e3ac6f45d68470547c6daa0baa`।
- GitHub read-back-এ workflow YAML এবং `supabase/config.toml` content পুনরায় যাচাই করা হয়েছে।
- Workflow GitHub Actions runner-এ `supabase/setup-cli@v3` দিয়ে Supabase CLI install করে `supabase config validate` চালাবে। এই validation local config parse/schema/key/type পরীক্ষা করে; Supabase API-তে connect করে না এবং project settings/schema/data পরিবর্তন করে না।
- প্রথম status snapshot-এ completed check দেখা যায়নি; পরবর্তী read-back-এ Run #1-এর job ও logs পরীক্ষা করে validation PASS নিশ্চিত করা হয়েছে (নিচের ফলাফল দেখুন)।
- একই সময়ে Supabase connector পুনরায় পরীক্ষা: দুই সংযুক্ত account-এ `list_projects` = empty; `get_project(arjgfuerunsxkonfkord)` = Permission Denied। নতুন project access এখনো নেই।
- `db.major_version = 17` CLI config schema-তে অনুমোদিত value; কিন্তু remote project-এর `SHOW server_version;` output না পাওয়ায় প্রকৃত remote major version match এখনো অযাচাইকৃত।
- কোনো database SQL, migration, Auth identity, বা Production resource পরিবর্তন করা হয়নি।

**Next:** Config validation PASS। Supabase OAuth connection-এ নতুন project access না পাওয়া পর্যন্ত remote Postgres version এবং Auth migration কাজ স্থগিত থাকবে।


### Config validation workflow — ফলাফল সংশোধন (Run #1 PASS)

- Workflow run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46411841212
- Run ID: `46411841212`; job ID: `141824471621`; commit: `2b7e61ff35e772e3ac6f45d68470547c6daa0baa`।
- Supabase CLI version: `3.4.0`।
- সব job step সফল; বিশেষ করে `Install Supabase CLI`, `Show CLI version`, এবং `Validate config without connecting to Supabase` — সব `success`।
- CLI output: `✓ supabase/config.toml is valid`। অতএব বর্তমান TOML syntax ও CLI config schema validation PASS।
- এই validation local config পরীক্ষা; এটি Supabase remote Project-এ connect করেনি এবং remote Postgres major version যাচাই করেনি।
- Supabase connector access-এর অবস্থা অপরিবর্তিত: দুই linked account-এ project list empty এবং নতুন project `arjgfuerunsxkonfkord`-এ Permission Denied।


## ৩০ নভেম্বর ২০২৬ — Supabase Remote PostgreSQL version ও Connector access পুনঃযাচাই

এই পুনঃযাচাইয়ে Supabase connector-এর উভয় সংযুক্ত account-এ আলাদাভাবে একই read-only পরীক্ষা চালানো হয়েছে:

| Connector account | `list_projects` | `get_project(arjgfuerunsxkonfkord)` |
|---|---|---|
| Primary (`link_6b0aba2110148191b970ff0437b3cb0d`) | `{"projects":[]}` | `Permission Denied` |
| MASTER WORLD VIP (`link_6b0d43cd65cc8191af49b00f6728d748`) | `{"projects":[]}` | `Permission Denied` |

### ফলাফল
- নতুন Project ref: `arjgfuerunsxkonfkord` — connector দিয়ে এখনো discover/read করা যাচ্ছে না।
- Remote PostgreSQL version: **UNVERIFIED**। `SHOW server_version;` চালানো সম্ভব হয়নি।
- `supabase/config.toml`-এ `db.major_version = 17` রাখা আছে এবং GitHub Actions Run #1-এ Supabase CLI 3.4.0 দিয়ে local config validation PASS হয়েছে। এই ফল remote database-এর version 17 প্রমাণ করে না।
- দুই account-এ project list খালি এবং direct project lookup permission denied — দুইটিই পুনরায় নিশ্চিত।
- এই যাচাইয়ে কোনো SQL execute, migration apply, Auth change, project setting change বা Production resource write করা হয়নি। পুরোনো Production project `lztbbrzeuyjkuiyzrsxp` স্পর্শ করা হয়নি।

### একমাত্র পরবর্তী বাধা
ChatGPT Settings → Apps/Plugins → Supabase থেকে Supabase connection পুনরায় authorize/reconnect করে নতুন Project `arjgfuerunsxkonfkord`-এ access দিতে হবে। এরপর প্রথমে `get_project` দিয়ে access/health read-back, তারপর read-only SQL `SHOW server_version;` চালিয়ে remote major version নিশ্চিত করতে হবে। Access না পাওয়া পর্যন্ত config-এর version value বদলানো বা কোনো migration apply করা যাবে না।


## ৩০ নভেম্বর ২০২৬ — New Project PostgreSQL Preflight workflow যোগ

- নতুন workflow: `.github/workflows/supabase-postgres-preflight.yml`
- Commit: `caeec18c86d5f558b23a49135ad23a8a2ca74c8c`
- Workflow কেবল `workflow_dispatch`-এ হাতে চালু হবে; কোনো push-এ স্বয়ংক্রিয়ভাবে database-এ যাবে না।
- এটি কেবল নতুন Project ref `arjgfuerunsxkonfkord`-এর জন্য নির্ধারিত `NEW_SUPABASE_DB_URL` GitHub Actions secret চায়। Secret না থাকলে fail-closed হবে।
- Connection যাচাইয়ে Session Pooler host, port 5432, database `postgres`, এবং username `postgres.arjgfuerunsxkonfkord` মিলিয়ে দেখে; connection string/secret log করে না।
- `PGOPTIONS=-c default_transaction_read_only=on` দিয়ে শুধু `SHOW server_version;` পড়ে এবং remote major version-কে `supabase/config.toml`-এর `db.major_version`-এর সঙ্গে তুলনা করে। কোনো schema/data/Auth/migration write command নেই।
- **গুরুত্বপূর্ণ:** workflow তৈরি ও GitHub-এ commit হয়েছে; এখনো run করা হয়নি। `NEW_SUPABASE_DB_URL` secret configure না করা পর্যন্ত remote version result পাওয়া যাবে না। তাই Remote PostgreSQL version এখনো **UNVERIFIED**।
- Workflow source GitHub থেকে read-back করে মিলিয়ে দেখা হয়েছে; তবে GitHub Actions YAML parser/বাস্তব run এখনো যাচাই হয়নি। Workflow run PASS না হওয়া পর্যন্ত remote version check verified বলা যাবে না।

### SQL/Auth অবস্থা — নতুন Project

- Supabase connector-এর সর্বশেষ `get_project(arjgfuerunsxkonfkord)` চেষ্টাতেও `You do not have permission to perform this action` পাওয়া গেছে।
- তাই নতুন Project-এ SQL execute, Auth settings/user creation, migration apply, কিংবা remote database read-back করা যায়নি।
- `database/001_core_schema.sql` এখনো draft/source file; এটি migration directory-তে নয় এবং remote database-এ apply হয়নি। এটি OWNER/ADMIN/MEMBER role mapping ও profile RLS-এর প্রাথমিক draft; security review ও disposable test ছাড়া apply করা যাবে না।
- কোনো SQL/Auth পরিবর্তন সফল হয়েছে বলে দাবি করা হচ্ছে না। পুরোনো Production project `lztbbrzeuyjkuiyzrsxp` অপরিবর্তিত রাখা হয়েছে।
- **পরবর্তী নির্দিষ্ট কাজ:** GitHub Actions → Settings → Secrets and variables → Actions-এ নতুন Project-এর Session Pooler connection string-কে `NEW_SUPABASE_DB_URL` নামে secret হিসেবে যোগ করে workflow চালাতে হবে। Secret অবশ্যই নতুন Project-এর হতে হবে; পুরোনো Production connection ব্যবহার করা যাবে না। এরপর Supabase connector access পুনরায় authorize করে project health read-back, remote version PASS, তারপর reviewed Auth/RBAC migration dry-run ও role tests করতে হবে।


## ৩০ নভেম্বর ২০২৬ — PostgreSQL/SQL/Auth access পুনরায় যাচাই

- নতুন Project `arjgfuerunsxkonfkord`-এ দুইটি সংযুক্ত Supabase account দিয়েই `get_project` এবং read-only `SHOW server_version;` চেষ্টা করা হয়েছে।
- Primary এবং MASTER WORLD VIP — উভয় account-এ উভয় call-ই `You do not have permission to perform this action` দিয়ে ব্যর্থ।
- অতএব Remote PostgreSQL version এখনো **UNVERIFIED**; কোনো SQL execute হয়নি।
- GitHub Actions secret `NEW_SUPABASE_DB_URL`-এর value/উপস্থিতি connector দিয়ে পড়া যায় না; কোনো secret তৈরি বা পরিবর্তন করা হয়নি। নতুন Project-এর credentials ব্যবহারকারী ছাড়া নিরাপদে তৈরি করা সম্ভব নয়।
- PostgreSQL preflight workflow source GitHub read-back-এ আছে; কিন্তু এই সংযুক্ত GitHub tools-এ workflow dispatch বা repository Actions secret management action নেই। তাই workflow run করা/secret যোগ করা সম্ভব হয়নি।
- `database/001_core_schema.sql` draft হিসেবেই আছে। Auth settings/user, OWNER/ADMIN/MEMBER role enforcement, migrations বা SQL কোনোটি নতুন Project-এ apply হয়নি।
- পুরোনো Production `lztbbrzeuyjkuiyzrsxp`-এ কোনো পরিবর্তন হয়নি।
- **Next gate:** Supabase connector-কে নতুন Project-এ permission দিতে হবে এবং GitHub repository Actions secret-এ কেবল নতুন Project-এর Session Pooler URL যোগ করতে হবে। তারপর version preflight PASS, schema security review, disposable validation, migration apply এবং পৃথক OWNER/ADMIN/MEMBER login/permission tests। এই gate পাসের আগে SQL/Auth কাজ এগোবে না।


## ১ ডিসেম্বর ২০২৬ — নতুন Project Remote Schema ও Backup/Restore live evidence

**Target:** `MASTER-WORLD-VIP-NEW` / `arjgfuerunsxkonfkord`; পুরোনো Production ref `lztbbrzeuyjkuiyzrsxp` এই কাজের target নয়।

### Remote schema
- Read-only workflow: `.github/workflows/new-supabase-remote-schema-baseline.yml`.
- Successful run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46482895022
- Artifact: `new-supabase-remote-schema-baseline`, ID `15407274401`, size 10,362 bytes, retention through 14 Dec 2026.
- Confirmed: PostgreSQL 17.12; database size about 11 MB; no application relations in `public`; no RLS policies returned by `pg_policies` at this point.
- Platform-managed schemas/objects are present: Auth, Realtime, Storage, Vault. History tables discovered: `auth.schema_migrations`, `realtime.schema_migrations`, and `storage.migrations`. Therefore, absence of `supabase_migrations.schema_migrations` does not mean all migration history is absent.
- First report listed migration-history table names only; it did not yet capture the actual version rows. Updated workflow now captures Auth/Realtime/Storage version rows; successful updated run still needs confirmation.
- Workflow update commits: main `f76936d6d3c7c6bef29dd642df862b19d303baf7`; clean branch `d1620bef31f0ff52f51c4083d6b087ee3bb730af`.

### Backup / restore
- New workflow: `.github/workflows/new-supabase-encrypted-backup-restore.yml`.
- First run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46483092048 — FAILED at checksum verification in the isolated restore step.
- Verified from job logs: target identity check PASS; backup passphrase check PASS; Supabase CLI roles/schema/data export PASS; encrypted archive creation PASS. The SHA256 manifest stored absolute paths under the ephemeral runner's original temp directory; after extraction, `sha256sum -c` looked for files at the old paths and failed.
- Corrected checksum manifest to use relative filenames, and configured a workflow-file push trigger for the next validation run. Main commit `a64562aac1317f6f9be5cafaad55decb39ccd431`; clean branch sync `5e1364c14cfc5205b7a8426dec83a9d0ccd93d63`.
- The failed run uploaded no artifact. Thus no durable encrypted backup artifact or successful isolated restore is proven yet. A new run must complete decryption, checksum verification, local Supabase restore, table verification and encrypted artifact upload.

### Safety decision
- Production migration: NOT APPLIED.
- OWNER / ADMIN / MEMBER Auth provisioning: NOT DONE.
- Edge Function deployment: NOT DONE.
- Real login / permission tests: NOT DONE.
- Login remains DISABLED.
- Do not use the legacy main-branch backup workflow for this new target without a verified target guard; its old migration dry-run workflow is hard-coded to legacy ref `lztbbrzeuyjkuiyzrsxp`.
- Next gate: capture actual platform migration version rows; complete the corrected encrypted backup + isolated restore workflow; review the resulting schema baseline and migration diff. Only after those pass may a separate explicit production-migration approval be requested.

**Status:** REMOTE CATALOG SNAPSHOT PASS; PLATFORM MIGRATION VERSION LIST PENDING; BACKUP EXPORT/ENCRYPTION PASS; RESTORE TEST FAILED ON FIXED PATH BUG (FIX COMMITTED, RETEST NOT YET VERIFIED); RECOVERABLE BACKUP NOT VERIFIED; MIGRATION/AUTH/EDGE DEPLOY/LOGIN TESTS BLOCKED.


## 13. ১ ডিসেম্বর ২০২৬ — নতুন Supabase Project ও Failed Run Audit (প্রমাণভিত্তিক)

**সক্রিয় rebuild target (এই কাজের জন্য):** Supabase project ref `arjgfuerunsxkonfkord` (Project: `MASTER-WORLD-VIP-NEW`)। এই target-কে পুরোনো `lztbbrzeuyjkuiyzrsxp` project-এর সঙ্গে গুলিয়ে ফেলা যাবে না। উপরের পুরোনো sections ঐতিহাসিক legacy-project audit হিসেবে থাকবে।

### Remote Schema Baseline — Run 46482895022
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46482895022
- Job conclusion: `success`; artifact ID `15407274401` successfully uploaded.
- Artifact: `new-supabase-remote-schema-baseline` (10,362 bytes; 14-day retention).
- Artifact ZIP সরাসরি download ও contents inspect করা হয়েছে।
- প্রমাণিত: PostgreSQL 17.12; database size 11 MB; report-এ `public` application relation/column/policy/function list খালি।
- `pg_policies` snapshot-এ policy row পাওয়া যায়নি।
- migration-history candidate query-তে `auth.schema_migrations` এবং `realtime.schema_migrations` পাওয়া গেছে। Artifact-এ migration version row capture ছিল না; অতএব প্রকৃত Auth/Realtime migration version inventory এখনো অজানা।
- Artifact-এর `relations.txt` ও `columns.txt` থেকে পরে নিশ্চিত হয়েছে `storage.migrations` table আছে; এর columns `id`, `name`, `hash`, `executed_at`। Version rows artifact-এ ছিল না।
- Run #46482895022-এ actual platform migration version step ছিল না (artifact-এ 9 files)। পরে workflow-তে version capture step যোগ হয়েছে, কিন্তু সেই updated step-এর successful run এখনো যাচাই করা হয়নি।
- এই report read-only catalog snapshot; complete application schema baseline বা migration readiness approval নয়।

### Encrypted Backup/Restore — Run 46483092048
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46483092048
- Job conclusion: `failure`; কোনো artifact upload হয়নি।
- Target input validation, Supabase CLI install, roles/schema/data SQL export এবং AES-256-CBC/PBKDF2 encryption সফল হয়েছিল।
- Restore step checksum validation-এ ব্যর্থ হয়: manifest-এ absolute runner paths ছিল, কিন্তু extracted archive-এ সেই paths আর ছিল না। Log error: `sha256sum: .../mwvip-backup/data.sql: No such file or directory` (roles/schema-ও একইভাবে fail)।
- ফলে local isolated database restore শুরুই হয়নি; recoverable encrypted backup artifact তৈরি/আপলোডের প্রমাণ নেই।
- বর্তমান workflow source-এ checksum generation relative paths-এ সংশোধিত হয়েছে: backup directory-তে `cd` করে `sha256sum roles.sql schema.sql data.sql`। এই correction এখনো সফল run দিয়ে যাচাই করা হয়নি।
- Workflow-তে `supabase db start`-এর আগে restore-check workdir তৈরি/initialization, role dump restore-এ built-in Supabase roles collision হতে পারে কি না, এবং SQL restore ordering/semantics পুনরায় code review করতে হবে। কোনো restore success claim করা যাবে না যতক্ষণ না actual local restore assertions ও artifact upload সফল হয়।
- Run log-এ Supabase CLI remote target host `aws-1-ap-southeast-2.pooler.supabase.com` দেখা যায়। Secret value প্রকাশ করা হয়নি। Workflow বর্তমানে project ref/username এবং generic pooler suffix যাচাই করে; expected region/host exact-match করে না। Project dashboard-এর region-এর সঙ্গে host মিলিয়ে দেখা বাকি; শুধু log host দেখে ভুল target বলে সিদ্ধান্ত নেওয়া যাবে না।

### নিরাপত্তা ও পরবর্তী করণীয়
1. নতুন কোনো Run শুরু না করে backup workflow-এর restore design review ও schema history query-র robustness ঠিক করতে হবে।
2. Updated schema workflow-তে `auth.schema_migrations` ও `realtime.schema_migrations` table/column presence যাচাই করে version rows সংগ্রহ করতে হবে; optional/nonexistent table-এর hard-coded query workflow fail করাবে না।
3. Target project region dashboard metadata দিয়ে নিশ্চিত করে workflow-র connection identity guard-এ region/host assertion যোগ করতে হবে, যদি region নিশ্চিত হয়।
4. এরপরই সীমিত, উদ্দেশ্য-নির্দিষ্ট validation Run চালিয়ে logs/artifact/restore assertions যাচাই করা যাবে।
5. Production migration apply, Auth account creation, Edge Function deployment এবং Login enable — সবই বন্ধ থাকবে যতক্ষণ না schema baseline ও recoverable backup/restore evidence সম্পূর্ণ হয় এবং পৃথক approval gate পূরণ হয়।

**Run coverage limitation:** এই audit-এ কেবল Run `46482895022` এবং `46483092048`-এর jobs/logs/artifacts সরাসরি যাচাই করা হয়েছে। Repository-র সর্বশেষ ২০টি Actions Run-এর সম্পূর্ণ তালিকা পাওয়া যায়নি; তাই অন্য failed runs-এর সংখ্যা বা কারণ সম্পর্কে কোনো দাবি করা হচ্ছে না।


### সংশোধনী — Schema Artifact-এর Storage Migration Table
পরবর্তী বিস্তারিত `columns.txt` ও `relations.txt` পরিদর্শনে দেখা গেছে, আগের অনুচ্ছেদের “Artifact-এ `storage.migrations` পাওয়া যায়নি” বক্তব্যটি ভুল/অসম্পূর্ণ ছিল। Artifact-এ `storage.migrations` table আছে; columns হলো `id`, `name`, `hash`, `executed_at`। `auth.schema_migrations`-এ `version` এবং `realtime.schema_migrations`-এ `version`, `inserted_at` আছে। তবে Run #46482895022-এর artifact-এ এদের actual row/version list নেই। অতএব table/column structure প্রমাণিত, কিন্তু migration version values এখনো সংগ্রহ করা বাকি।


## ১৪. ১ ডিসেম্বর ২০২৬ — Updated Migration Inventory ও সর্বশেষ ২০টি Actions Run পর্যালোচনা

### Updated Remote Schema Baseline — Run 46484094395
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46484094395
- Conclusion: `success`; artifact ID `15408462924`, 13,273 bytes; retention through 14 Dec 2026.
- Artifact download করে `platform-migration-history.txt` সরাসরি পরীক্ষা করা হয়েছে।
- Supabase platform history row counts:
  - Auth: **85** versions
  - Realtime: **98** versions
  - Storage: **82** versions
- Storage history table `storage.migrations`; fields `id`, `name`, `executed_at` সংগ্রহ হয়েছে।
- Remote DB version PostgreSQL 17.12; app-owned `public` schema-তে application relation/policy/function পাওয়া যায়নি।
- এটি platform service history-এর read-only inventory; project-specific application migration history নয় এবং Production migration readiness approval নয়।

### সর্বশেষ ২০টি Actions Run-এর তালিকা — read-only API audit
- Repository Actions API থেকে সর্বশেষ ২০টি Run পাওয়া গেছে (প্রায় ৩০ নভেম্বর ২০২৬, ১৮:00–১৮:25 UTC window)।
- ঐ snapshot-এ ২০টির মধ্যে: **৯টি failure, ৪টি cancelled, ৭টি success**।
- একই commit push-এ একাধিক workflow একসঙ্গে ট্রিগার হয়েছে; Pages build/deploy ও dynamic Pages workflow-র কিছু run concurrency-তে cancelled হয়েছে। Cancelled মানেই code/test failure নয়।
- Pages deploy run `46484094734`: build এবং deploy jobs success; post-deploy live verification ব্যর্থ। নির্দিষ্ট failure: live HTML-এ `id="adminAutoWorkPanel"` marker অনুপস্থিত। আগের Pages run `46482651730`-এও একই marker failure হয়েছে। এটি Supabase schema/backup failure নয়।
- Backup run `46484077002`: checksum step পেরিয়েছে; isolated restore-এ Supabase-managed Auth table `auth.custom_oauth_providers`-এর dump column `client_auth_method` local Auth image schema-তে অনুপস্থিত থাকায় restore ব্যর্থ। এটি checksum bug-এর পরের, আলাদা platform-version mismatch।
- Backup run `46483092048`: আগের checksum manifest absolute-path bug-এ ব্যর্থ হয়েছিল।
- `verify-supabase-migrations.yml`-এর run `46484091609`, `46484073225`, `46482928380`, `46482648586`, `46482642077` failure হিসেবে তালিকায় ছিল; GitHub Jobs API এই Run-গুলোর জন্য কোনো job row ফেরত দেয়নি। তাই তাদের root cause এই audit থেকে নির্ণয় করা যায়নি; অনুমান করে কোনো কারণ লেখা হচ্ছে না।
- অন্য ২০টির বাইরে থাকা Runs এখানে অন্তর্ভুক্ত নয়; এটি ঐ নির্দিষ্ট snapshot-এর audit, সম্পূর্ণ repository history নয়।

### Backup workflow সংশোধন — application-owned schema scope
- Root cause: default Supabase dump-এ managed Auth schema-র object/data এসেছে, কিন্তু disposable local Auth service-এর schema version remote service-এর সঙ্গে মেলেনি।
- নতুন backup scope স্পষ্টভাবে `public` application schema ও তার data-তে সীমিত করা হয়েছে; `auth`, `realtime`, `storage` managed schemas বাদ। কারণ: managed service schemas-এর backup/restore Supabase platform version-specific; এই workflow-তে তাদের direct restore নিরাপদে প্রমাণিত নয়।
- Encrypted archive-এ roles, public schema, public data এবং relative-path SHA256 manifest রাখা হয়।
- Source/restore উভয় দিকে public table row-count inventory তৈরি করে restore শেষে `diff -u` দিয়ে তুলনা যোগ হয়েছে।
- Backup artifact upload কেবল সব restore/assertion সফল হলে হয়।
- **সীমাবদ্ধতা:** এটি app-owned PostgreSQL `public` schema backup; সম্পূর্ণ Supabase account/platform backup নয়। বর্তমানে baseline-এ public application table শূন্য, তাই বর্তমান app data backup scope ছোট/শূন্য হতে পারে। ভবিষ্যতে Auth users বা Storage files থাকলে সেগুলোর জন্য পৃথক supported export/restore strategy প্রয়োজন।
- Main branch commits: `6be388838ac315523be7f5579e665effde6415d3`, `e6b5a057d805217cdb16b32147050f61e94fae1c`, `214ba81982eb23b72aafb9f3f2f79f6052612611`.
- Clean branch commits: `332bd50391b8491b34c8cd3fbe20a0d29bd7c2d1`, `97405c675ae9b0a8127be4162c7afbc71b2681fe`, `52753d0d5fc629ed735294c8b4c6a742cdc36670`.
- Source file: `.github/workflows/new-supabase-encrypted-backup-restore.yml`.
- এই workflow edit-গুলোর পর push trigger-এ নতুন validation run queue হয়েছে; final restore success/artifact upload এখনো যাচাই হয়নি। Run status terminal success না হওয়া পর্যন্ত recoverable backup verified বলা যাবে না।

### পরবর্তী নিরাপত্তা Gate
1. Backup validation run-এর restore result ও encrypted artifact upload যাচাই।
2. Pages post-deploy marker failure আলাদা করে live HTML/source comparison দিয়ে ঠিক করা; Supabase backup test-এর সঙ্গে মেশানো যাবে না।
3. `verify-supabase-migrations.yml` failure run-এর job detail অনুপস্থিত; workflow file ও push context source-level review করতে হবে।
4. Full Supabase platform backup (Auth users, Storage object bytes, config/secrets) এই public-schema artifact দ্বারা পূরণ হয় না; production account-level disaster recovery-এর জন্য Supabase-supported independent backup plan প্রয়োজন।
5. Production migration, Auth provisioning, Edge Function deployment, real login test এবং Login enable এখনো BLOCKED; আলাদা অনুমোদন ও সফল safety evidence ছাড়া কোনো live change নয়।


### Backup workflow validation queue — ১ ডিসেম্বর ২০২৬, ০০:৩৫ UTC-এর পর read-back
- Main branch latest backup workflow commit: `214ba81982eb23b72aafb9f3f2f79f6052612611`.
- Clean branch workflow sync commit: `52753d0d5fc629ed735294c8b4c6a742cdc36670`.
- Run `46485675093` তখনও `in_progress`; restore step চলছিল। এই run-টি প্রথম public-schema-only change-এর commit-এ শুরু হয়েছিল; row-count equality assertion পরের commit-এ যোগ হয়েছে।
- Run `46485769904` তখন `pending`; এটি সর্বশেষ row-count comparison change-সহ validation attempt।
- অতএব কোনোটি terminal success নয়; artifact upload বা recoverable application backup এখনো **UNVERIFIED**। Run শেষ হলে logs, artifact list, artifact checksum এবং restore assertion read-back করতে হবে।
- এই audit-এর পর handover commit: `ff4f9163d3a10d725c3a0d100a698f9ab1a756cd` (clean branch)।


## ১৫. ১ ডিসেম্বর ২০২৬ — Encrypted Backup/Restore + Row-count Validation সফল

**Target:** Supabase project `MASTER-WORLD-VIP-NEW` / `arjgfuerunsxkonfkord`. Legacy project `lztbbrzeuyjkuiyzrsxp` নয়।

### সর্বশেষ Run #46485769904 — SUCCESS
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46485769904
- Run ID: `46485769904`; job ID: `142085652193`.
- Commit used by workflow: main `214ba81982eb23b72aafb9f3f2f79f6052612611`; workflow checked out clean branch at `ca6bc80c19e57d4db1933bf10ab45904c248b3c1`.
- Job conclusion: `success`; all steps completed successfully.
- Target identity and protected backup passphrase validation: PASS; secret values were masked and not recorded.
- Export of roles, public schema and public data: PASS.
- Encryption: PASS.
- Decryption and SHA-256 checks: PASS (`roles.sql`, `schema.sql`, `data.sql` all returned `OK`).
- Isolated local Supabase restore: PASS.
- Source-vs-restored public table row-count comparison using `diff -u`: PASS.
- Restored public table count: `0` (consistent with the current empty app-owned public schema baseline).
- Encrypted artifact upload: PASS.

### Artifact evidence
- Artifact: `master-world-vip-new-encrypted-db-backup`
- Artifact ID: `15407799243`
- Size: `2,091 bytes`
- Retention expires: 7 December 2026 (GitHub Actions artifact retention).
- GitHub artifact: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46485769904/artifacts/15407799243
- Artifact SHA-256: `97f5f06dcefdc4404fee020b32eb48264ce5823193fbb946f5218c55160e637d`
- Artifact ZIP was downloaded and independently inspected in the working environment. It contains `mwvip-backup.tar.gz.enc` (1,680 bytes) and its `.sha256` manifest (104 bytes); downloaded ZIP SHA-256 matched GitHub's artifact digest.
- This proves a recoverable encrypted application-schema backup and successful isolated restore of the current `public` schema snapshot.

### Scope limitation — do not overstate backup coverage
This workflow intentionally exports only application-owned PostgreSQL `public` schema and its data, plus roles required for that restore. Supabase-managed `auth`, `realtime`, and `storage` schemas are excluded. It does not back up Auth user accounts, Storage object bytes, project configuration, API keys/secrets, Edge Function deployments, or other Supabase platform state. A separate supported recovery plan is required before claiming full-project disaster recovery. The artifact is small because the current public application table count is zero. Artifact expires 7 Dec 2026; preserve/renew it through an approved secure retention process before expiry if needed.

### Safety gate status after successful Run
- Application public-schema encrypted backup + isolated restore + row-count validation: **PASS**.
- Complete Supabase account/platform backup: **NOT PROVEN / OUT OF SCOPE**.
- Production schema migration: **NOT APPLIED**.
- OWNER / ADMIN / MEMBER Auth provisioning: **NOT DONE**.
- Edge Function deployment: **NOT DONE**.
- Real login and role/RLS permission tests: **NOT DONE**.
- Login: **DISABLED**.

A successful public-schema restore test does not authorize Production migration. Continue only with read-only migration/source review and non-production validation until the separate exact approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS` is explicitly supplied by the owner. Do not create Auth users, deploy Edge Functions, or enable login before the applicable gates and tests pass.

### Next actions
1. Review the current new-project migration files, dependencies, and expected schema effects without applying them.
2. Run or inspect only preview/dry-run with `apply_migrations=no` if the workflow is explicitly guarded to target `arjgfuerunsxkonfkord`; never use legacy-project workflows.
3. Prepare a clear remaining checklist for separate Auth user provisioning, Edge Function deployment, and OWNER/ADMIN/MEMBER login/RLS tests. These live changes remain blocked until migration is approved and safely applied.
4. Keep this handover current with evidence; do not rerun the already-successful backup workflow unless the backup scope/code/config changes or artifact must be renewed.


## ১৬. ১ ডিসেম্বর ২০২৬ — Migration Preview প্রস্তুতি ও Role/Auth Source Review

### Read-only PostgreSQL preflight — Run 46481097095
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46481097095
- Conclusion: `success`; job ID `142068311357`.
- Dedicated connection identity guard: PASS; project username/ref matched `arjgfuerunsxkonfkord`.
- Remote PostgreSQL version: `17.12`; configured major version: `17`; match PASS.
- The workflow warned that `supabase_migrations.schema_migrations` is absent. Therefore application migration history is not confirmed by that table; do not assume the single local migration has already been applied or repair history blindly.
- This was a read-only preflight. No schema/data write was performed.

### Auth/RBAC source checks — Run 46479499997
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46479499997
- Conclusion: `success`; job ID `142062661247`.
- Log output: `PASS: Expanded Auth/RBAC source safety checks. Static validation only; no Supabase connection, migration, or live login is performed.`
- Reviewed current clean-branch source: one migration `20261130120000_secure_role_auth_foundation.sql`; Edge Function source `supabase/functions/role-gate/index.ts`; role acceptance checklist `tests/role-acceptance.md`.
- Source-level design uses server-only `user_roles` mapping, RLS/privilege restrictions, JWT validation before role lookup, and keeps browser login controls disabled. These source checks are not live permission or login tests.

### New migration preview workflow — source prepared, run not yet verified
- Added `.github/workflows/new-supabase-migration-preview.yml` on the clean rebuild branch.
- Commits: initial `be282de33615c96d993db1f3ed89ad10c70e1aaa`; CLI v3 update `1de44e08c7c79d1e56703bda91c5d8e338714562`.
- It has an explicit target identity guard for `arjgfuerunsxkonfkord`, checks the CLI help for preview flags, and runs `supabase db push --dry-run --remote="$NEW_SUPABASE_DB_URL"` only. No apply command is included.
- Supabase CLI v3 changed remote-target behavior: use `--remote`; `--db-url` is deprecated. The workflow source was updated accordingly. Current docs: https://supabase.com/docs/reference/cli/introduction and https://supabase.com/changelog?types=breaking-change
- **Important:** no Actions run for this new workflow has been observed yet. Therefore migration preview is NOT VERIFIED. Do not claim the pending migration has been dry-run successfully.
- No Production migration, Auth user creation, Edge Function deployment, or login enablement was performed.

### Current exact remaining work
1. Execute and inspect the new migration-preview workflow; confirm the remote target and pending migration list. It must remain dry-run only.
2. Review the migration plan and SQL dependencies; perform disposable/non-production schema validation before requesting approval.
3. Obtain the owner's separate exact Production apply approval `APPLY-MASTER-WORLD-VIP-MIGRATIONS`. Until that is explicitly provided, Production migration remains blocked.
4. After an approved migration is safely applied, provision the three verified Auth identities and role rows; deploy the role-gate Edge Function; then run positive and negative OWNER/ADMIN/MEMBER permission tests.
5. Keep all login controls disabled until the real login and role-isolation acceptance tests pass.

**No live Production change was made in this update.**


## ১৭. ১ ডিসেম্বর ২০২৬ — Migration Preview Run সম্পন্ন এবং SQL/RBAC Source Review

### Latest guarded dry-run — SUCCESS
- Latest run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46486741770
- Run ID: `46486741770`; job ID: `142088221607`.
- Workflow commit: `1de44e08c7c79d1e56703bda91c5d8e338714562`.
- Job conclusion: `success`; all six operational steps succeeded.
- Target identity guard: PASS for `MASTER-WORLD-VIP-NEW` / `arjgfuerunsxkonfkord`; secret value was not printed.
- Supabase CLI help verification: PASS for `--dry-run` and `--remote`.
- Command executed: `supabase db push --dry-run --remote="$NEW_SUPABASE_DB_URL"`.
- CLI explicitly logged: `DRY RUN: migrations will *not* be pushed to the database.`
- Exact pending migration list:
  - `20261130120000_secure_role_auth_foundation.sql`
- CLI ended with `Finished supabase db push.`; workflow emitted `PASS: preview command completed with --dry-run; no migrations were applied.`
- Earlier run `46486703433` also succeeded using the initial workflow revision; the latest run above is authoritative because it includes CLI v3 flag verification.
- No artifacts were generated for this workflow; preview output is available in the job logs.

### Interpretation and limitation
- Exactly one migration is pending according to this remote dry-run.
- This preview confirms target connection, remote migration comparison, and CLI dry-run behavior. It does **not** execute the migration SQL against PostgreSQL, prove all statements will apply cleanly, or test RLS behavior. It is not a production migration.
- Previous read-only preflight `46481097095` warned that `supabase_migrations.schema_migrations` was absent. The dry-run nevertheless identified the local migration as pending. Do not manually create/alter migration history or assume the migration has been applied.
- The only app migration currently present in the clean branch is `20261130120000_secure_role_auth_foundation.sql`.

### Read-only source review of the pending migration and role gate
- Reviewed `supabase/migrations/20261130120000_secure_role_auth_foundation.sql`, `supabase/functions/role-gate/index.ts`, `tests/role-acceptance.md`, and `tests/auth-security-source-check.mjs`.
- Source design observed: `user_roles` accepts only OWNER/ADMIN/MEMBER; RLS is enabled and forced; client grants are revoked; service_role is the only database role granted access to the role map; profile select/update policies are scoped to `auth.uid()`.
- Edge Function source validates the supplied JWT with `auth.getUser(token)` before reading only that user's role; service-role key is read from server environment, not browser code; response disables caching.
- Existing source-security workflow Run `46479499997` succeeded, but is static validation only.
- Acceptance checklist explicitly remains NOT RUN. No actual Auth UUIDs, login sessions, positive/negative role tests, or live RLS isolation evidence exist yet.
- Review is source-level only; no SQL has been applied and no Edge Function deployed.

### Current decision / blockers
- Migration preview: **PASS — one migration pending**.
- Migration SQL execution against disposable PostgreSQL: **NOT YET TESTED**.
- Remote migration history table: **not confirmed by preflight; warning recorded**.
- Production migration: **BLOCKED — not approved**.
- Auth provisioning / Edge Function deployment / real login tests: **BLOCKED until approved migration and controlled test sequence**.
- Login controls remain disabled.
- Do not interpret the user's request to continue updating the project as the explicit production approval phrase. The exact separate approval remains `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.

### Next safe actions
1. Validate the pending SQL in a disposable PostgreSQL/Supabase environment that matches PostgreSQL 17 and has Auth schema compatibility; do not use the live target for trial-and-error.
2. Resolve the absent migration-history table through documented Supabase CLI/project state inspection, not manual history edits.
3. After disposable SQL validation, prepare a concise migration impact/rollback note and request the owner's explicit Production apply approval.
4. Only after approval, apply once to the verified new project, read back schema/RLS/policies, then provision verified Auth identities, deploy Edge Function, and execute all positive/negative OWNER/ADMIN/MEMBER acceptance tests.
5. Keep login disabled until all live acceptance tests pass.

**As of this update, no Production database writes, Auth account creation, Edge Function deployment, or login enablement occurred.**

## ১৮. ১ ডিসেম্বর ২০২৬ — Disposable PostgreSQL 17 SQL/RLS validation যোগ

- Added test harness: `tests/disposable-role-auth-sql-test.sh`.
- Updated workflow: `.github/workflows/new-supabase-migration-preview.yml`.
- Commit: `a23a0c6109de0156e6f4e08b7137c1d35e0e456c` (test harness); workflow update commit: `e83efef634e96554ad629f5ce3f201301ed3f871`.
- New Actions run: [#46487542408](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46487542408).
- Run has two independent jobs. The existing target-guarded Supabase CLI dry-run completed **SUCCESS** again; no migration was applied. Disposable PostgreSQL job was still initializing its PostgreSQL 17 service at the time of this handover update; SQL/RLS test result is therefore **PENDING**, not PASS.
- Disposable test harness creates only temporary local test roles and a minimal `auth.users`/`auth.uid()` compatibility surface, applies the pending migration only to the ephemeral PostgreSQL service, then asserts: authenticated cannot read `public.user_roles`; a user sees and updates only their own profile; cross-user profile update affects zero rows; changing profile ownership is rejected by RLS `WITH CHECK`.
- This validates SQL execution and selected database authorization behavior on PostgreSQL 17 with a minimal Auth compatibility shim. It is **not** a full Supabase Auth stack test and cannot replace live Supabase integration/acceptance tests.
- No Supabase Production database, Auth users, Edge Functions, or login settings were changed.
- Supabase CLI v3 guidance checked against current official docs: hosted DB commands require explicit `--remote`; CLI v3 defaults database commands to local stack. See https://supabase.com/docs/guides/local-development/cli-workflows and https://supabase.com/docs/guides/local-development/cli/migrating-to-v3.
- Next: inspect run #46487542408 until the disposable job reaches a terminal result; fix only a demonstrated test failure, then inspect migration-history state and write the migration impact/rollback note. Production approval remains a separate gate: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.

## ১৯. ১ ডিসেম্বর ২০২৬ — Disposable SQL/RLS পরীক্ষা PASS; impact/rollback নোট প্রস্তুত

### Disposable PostgreSQL 17 test — PASS
- Run: [#46487542408](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46487542408)
- Job `142091048478`: **success** — pending migration executed only in temporary PostgreSQL 17 service.
- Job `142091048985`: **success** — target-guarded remote dry-run still reports preview-only; no production migration applied.
- SQL log confirms:
  - Migration DDL completed.
  - Authenticated role was denied access to `public.user_roles`.
  - Owner-scoped profile SELECT and self-update assertions passed.
  - Cross-user profile update affected zero rows.
  - Attempt to reassign a profile's `user_id` was rejected by RLS `WITH CHECK`.
  - Final: `PASS: migration executes on disposable PostgreSQL 17; role-map and profile RLS assertions passed.`
- Scope limitation: test uses a minimal `auth.users`/`auth.uid()` compatibility shim, not the hosted Supabase Auth stack. It does not prove hosted JWT sessions, Edge Function deployment, or OWNER/ADMIN/MEMBER end-to-end login.

### Migration impact/rollback note
- Added `docs/AUTH_FOUNDATION_MIGRATION_IMPACT_ROLLBACK_BN.md`.
- It documents created tables/constraints/grants/policies, Auth-user cascade implications, pre-apply checks, and a guarded manual rollback outline.
- Rollback explicitly forbids `CASCADE` and dropping tables if they pre-existed or contain data.
- No rollback SQL has been executed.

### Current connector access observation
- Read-only `list_projects` was checked using both available Supabase connected-account link IDs; both returned an empty project list. This connector session therefore cannot currently verify or operate on `arjgfuerunsxkonfkord` through project-scoped tools.
- No Auth-user creation tool is exposed in the connected Supabase tool set. Do not claim OWNER/ADMIN/MEMBER Auth users have been provisioned.
- GitHub source confirms role-gate code exists, but the live Edge Function list/deployment state has not been verified in the correct Supabase project context.

### Current status
- Disposable PostgreSQL 17 migration execution: **PASS** (limited compatibility shim).
- Selected database RLS assertions: **PASS**.
- Remote dry-run: **PASS**, still one pending migration until production apply.
- Migration impact/rollback note: **PREPARED**.
- Migration-history table warning: **UNRESOLVED**; do not manually create/edit migration history.
- Production migration: **BLOCKED** pending documented migration-history inspection, live schema/backup preflight, and exact approval `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
- OWNER/ADMIN/MEMBER Auth provisioning: **NOT DONE**.
- Edge Function deployment: **NOT VERIFIED / NOT DEPLOYED by this workflow**.
- Live Auth/JWT/role-permission/login acceptance tests: **NOT RUN**.
- Login: **DISABLED**.

### Next actions
1. Reconnect/authorize the Supabase connector account that actually owns `MASTER-WORLD-VIP-NEW` so project-scoped read-only checks can resolve `arjgfuerunsxkonfkord`.
2. Inspect remote migration history and live public schema/policies/grants without writes.
3. Confirm the backup artifact remains available and create a fresh backup before any future production write if needed.
4. Present the exact migration impact/rollback note and request the separate approval phrase.
5. Only after approval and successful apply/read-back, provision the three Auth identities, assign verified role rows, deploy role-gate with JWT verification on, and execute real positive/negative role tests.
6. Enable login only after all acceptance tests pass.

**No Production database write, Auth-user creation, Edge Function deployment, or login enablement occurred in this update.**


## ২০. ১ ডিসেম্বর ২০২৬ — ব্র্যান্ড/Free Plan নীতি ও Connector-বিকল্প Read-only Diagnostic

### স্থায়ী Product Direction — মালিকের স্পষ্ট নির্দেশ
- MASTER WORLD VIP-কে আগের অ্যাপের চেয়ে আরও শক্তিশালী, স্বতন্ত্র ও premium global brand হিসেবে তৈরি করতে হবে।
- 24/7 Automatic Work-এর **Free Plan কেবল Admin-এর নিজস্ব কাজের জন্য** থাকবে।
- সাধারণ Member-এর Auto Work চালাতে Paid Plan বাধ্যতামূলক; Free Admin entitlement কোনো Member account-এ প্রয়োগ করা যাবে না।
- Admin Free entitlement ও Member Paid-only enforcement প্রতিটি server-side work entry point, scheduler/queue/worker, order assignment এবং API-তে যাচাই করতে হবে; শুধু UI-তে লুকিয়ে রাখলে হবে না।
- Admin প্রয়োজনে Paid Plan-ও নিতে পারবেন; Free entitlement-কে Member-এর জন্য public/free earning promise হিসেবে দেখানো যাবে না।
- এই product rule পরবর্তী architecture, database policy, billing, automation এবং acceptance tests-এ বাধ্যতামূলক।

### Supabase Connector-এর বিকল্প — GitHub Actions diagnostic প্রস্তুত
- Added workflow: `.github/workflows/new-supabase-production-readiness.yml`.
- Commits: initial `d36d2a6a82a5d00893cf55a5e87e079836b576e5`; safe absent-history handling `dc761651772513bbdbc49e284c2e935bf62665cd`.
- Workflow uses only the existing GitHub secret `NEW_SUPABASE_DB_URL`; validates Session Pooler identity against project ref `arjgfuerunsxkonfkord`.
- It performs read-only PostgreSQL metadata/history inspection and `supabase migration list --remote=<database-url>`.
- It contains **no** `db push`, `migration repair`, SQL DDL/DML, Edge Function deploy, Auth user creation, or login enablement.
- This provides an alternate diagnostic path through GitHub Actions without Supabase project-list access. It does not itself fix migration history or perform production changes.
- Current GitHub connector does not expose a workflow-dispatch action. The workflow is configured to run on a commit touching its path; if GitHub does not automatically start it, owner may need to press **Run workflow** in Actions.
- Supabase CLI v3 documentation confirms remote database targeting with `--remote=<URL>`, migration history in `supabase_migrations.schema_migrations`, and hosted mutation confirmation requirements. References: https://supabase.com/docs/reference/cli/global-flags and https://supabase.com/docs/guides/local-development/cli/migrating-to-v3.

### Current state after this update
- New read-only diagnostic workflow source: committed; execution result not yet independently read back.
- Supabase Connector: still no project-list access; do not use the legacy project.
- Production migration history: unresolved until diagnostic run output is inspected.
- Production migration, Auth provisioning, Edge Function deployment, live role tests, and login activation: not performed by this update.
- Next safe step: inspect the diagnostic workflow run and use its output to decide the documented migration-history path; only then prepare separately gated production apply/deploy and real Auth acceptance tests.


## ২১. ১ ডিসেম্বর ২০২৬ — Auto Work Plan Policy সংশোধন (সর্বশেষ নির্দেশ; Section 20-এর Free Plan ব্যাখ্যা প্রতিস্থাপিত)

মালিকের সর্বশেষ স্পষ্ট নির্দেশ অনুযায়ী Section 20-এর “Free Plan কেবল Admin-এর নিজস্ব কাজ” কথাটি **শুধু নির্দিষ্ট একজন Admin-এর Free entitlement** হিসেবে ব্যাখ্যা করতে হবে; Automatic Work System-এর সামগ্রিক ব্যবহার Admin-এ সীমাবদ্ধ নয়। নিচের নিয়মই চূড়ান্ত:

- Automatic Work System OWNER, ADMIN ও MEMBER—সবার জন্য থাকবে।
- কেবল মালিক-নির্ধারিত একটি নির্দিষ্ট Admin account Free Plan পাবে।
- সেই নির্দিষ্ট Admin চাইলে Paid Plan-ও কিনতে পারবেন।
- অন্য Admin Free Plan পাবে না; Member-এর জন্য Free Plan নেই।
- সব Member সক্রিয় ও payment-verified Paid Plan কিনে Automatic Work ব্যবহার করবে।
- Free entitlement অন্য Admin বা Member-এ transfer/share/copy/inherit করা যাবে না।
- Plan-এর মেয়াদ, quota, usage, status এবং কাজ চালানোর অনুমতি Backend/Database থেকে নিয়ন্ত্রণ করতে হবে।
- শুধু UI gating যথেষ্ট নয়; API, Edge Function, order intake/assignment, scheduler, queue, worker, retry, webhook এবং wallet settlement-এ একই server-side entitlement validation বাধ্যতামূলক।
- নির্দিষ্ট Free Admin account verified Auth UUID দিয়ে owner-controlled allowlist-এ স্থির করতে হবে; email/user-editable metadata role বা entitlement-এর উৎস হবে না।
- Admin role থাকা মানেই Free Plan নয়; কেবল allowlisted এক Admin পাবে।

Policy specification: `docs/AUTO_WORK_PLAN_ACCESS_POLICY_BN.md`  
Policy commit: `8730c93db071ff3846c23e7d2c84d420a7bcfe04`  
Policy file: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/docs/AUTO_WORK_PLAN_ACCESS_POLICY_BN.md

### Implementation / activation status
- এই policy specification GitHub branch `clean-rebuild-master-world-vip`-এ commit করা হয়েছে।
- এটি এখনো Auto Work-এর live backend entitlement enforcement বা production database migration হিসেবে বাস্তবায়িত/যাচাইকৃত নয়।
- Supabase connector দিয়ে দুইটি available account link-এ `list_projects` চালালে উভয় ক্ষেত্রেই project list empty এসেছে; target project `arjgfuerunsxkonfkord`-এ সরাসরি read/write access এখনো প্রতিষ্ঠিত নয়।
- GitHub branch-এ পূর্বে দেখা handover-এ production migration, Auth provisioning, Edge Function deployment, live OWNER/ADMIN/MEMBER login tests ও login enablement **NOT DONE** হিসেবে নথিভুক্ত; নতুন live evidence ছাড়া status বদলানো যাবে না।
- তাই এই policy commit-কে “সম্পন্ন live system” বা “login চালু” বলা যাবে না।

### পরবর্তী বাস্তবায়নের ক্রম
1. Repository-র প্রকৃত বর্তমান tree ও Auto Work code/migration audit করে সব entry point শনাক্ত।
2. Policy অনুযায়ী entitlement schema ও shared server-side guard implement; disposable tests-এ Free Admin, অন্য Admin, Member unpaid/paid/expired এবং direct worker/queue invocation test।
3. Target Supabase `arjgfuerunsxkonfkord`-এর project access/migration history/schema নিশ্চিত; backup ও restore readiness পুনরায় যাচাই।
4. নিরাপদে অনুমোদিত migration apply এবং read-back verification।
5. OWNER/ADMIN/MEMBER Auth account provisioning, role-gate deploy, live JWT/permission tests।
6. সব positive/negative login ও plan acceptance test PASS হওয়ার পরেই login এবং Auto Work activation।

**এই আপডেটে কেবল policy specification ও handover correction commit হয়েছে। Production DB, live Auth users, Edge Functions, payment state বা login পরিবর্তন করা হয়নি।**


## ২২. ১ ডিসেম্বর ২০২৬ — Clean-rebuild branch-এর বাস্তব tree ও login release gate পুনরায় audit

- GitHub recursive tree read-back commit `290f329a5ab6cbd611ce31dc1a28c7b8d999e042`-এ সম্পন্ন।
- এই branch-এ OWNER/ADMIN/MEMBER static login pages, shared `app/shared/auth.js`, public config, password recovery/update source, role-gate source, একটি Auth foundation migration source এবং role-acceptance checklist আছে।
- `app/shared/config.js`-এ `authReleaseEnabled=false` এবং anonKey খালি। তিনটি login page-এ submit button disabled। এইগুলো intentional release gates।
- `app/shared/auth.js` successful sign-in ও role-gate check-এর পরেও স্পষ্টভাবে “Dashboard routing is not yet configured” দেখায়; তাই role-gate success হলেও end-to-end dashboard login journey এখনো সম্পূর্ণ নয়।
- `tests/role-acceptance.md`-এ live OWNER/ADMIN/MEMBER tests-এর status NOT RUN।
- এই branch-এর recursive tree-তে Auto Work control-plane migration, plan entitlement migration, task/order queue/worker backend source বা member/admin Auto Work application code পাওয়া যায়নি। পূর্ববর্তী handover-এ উল্লেখিত legacy Auto Work module-কে fresh branch-এ port/implement হয়েছে বলে ধরে নেওয়া যাবে না।
- Supabase দুই connector link-এর project discovery আবারও empty ছিল; target project access প্রতিষ্ঠিত নয়। তাই target DB migration/Auth/Edge Function write করা যায়নি।
- এই audit-এ কোনো login toggle enable, Auth user create, production migration apply, Edge Function deploy বা payment/plan activation করা হয়নি।

### বর্তমান release status
- Auto Work plan policy document + handover correction: **COMMITTED**।
- Auto Work backend enforcement / plan purchase / queue-worker integration: **NOT IMPLEMENTED / NOT VERIFIED in this branch**।
- OWNER/ADMIN/MEMBER login UI source: **PRESENT, DISABLED**।
- Supabase Auth identities + trusted roles: **NOT PROVISIONED / NOT VERIFIED**।
- Live JWT/role/plan tests: **NOT RUN**।
- Dashboard routing: **NOT CONFIGURED**।
- Login activation: **BLOCKED**।

### পরবর্তী engineering কাজ
1. Fresh branch-এ Auto Work application/backend-এর source architecture তৈরি বা অনুমোদিত existing module port করতে হবে; আগে legacy audit-এর role dependencies বদলে fresh `public.user_roles` ও নতুন entitlement model ব্যবহার করতে হবে।
2. নির্দিষ্ট Admin Free + all Members Paid-only policy-র server-side entitlement guard API, queue, scheduler, worker, order assignment, retry ও wallet settlement-এ integrate করতে হবে।
3. Disposable PostgreSQL 17 tests ও source/CI tests-এ entitlement matrix PASS করাতে হবে।
4. Supabase target access ও migration history unblock করে নিরাপদ backup/restore সহ production schema changes সম্পন্ন করতে হবে।
5. Auth provisioning, role-gate deploy, dashboard routing, live sign-in ও negative permission tests সম্পন্ন করতে হবে।
6. সব acceptance tests PASS হওয়ার পরেই login release flag চালু করতে হবে।

**সুতরাং policy document update সম্পন্ন; কিন্তু পূর্ণ Auto Work implementation ও login activation এখনো অসম্পন্ন।**


## ২৩. ১ ডিসেম্বর ২০২৬ — Supabase access পুনরায় যাচাই ও বিকল্প backend path

- Supabase connector-এর Primary (`link_6b0aba2110148191b970ff0437b3cb0d`) এবং MASTER WORLD VIP (`link_6b0d43cd65cc8191af49b00f6728d748`) উভয় link-এ `list_organizations` চালিয়ে শুধু `MASTER-WORLD-VIP-STAGING` (`ptylctclxanruaabqahi`) পাওয়া গেছে।
- উভয় link-এ `list_projects` ফলাফল খালি।
- উভয় link দিয়ে target `arjgfuerunsxkonfkord`-এ `get_project` Permission Denied দিয়েছে।
- সুতরাং এই connector links দিয়ে target database/auth migration বা Edge Function deploy করা যাবে না। Legacy project-এ কোনো পরিবর্তন করা হয়নি।
- Read-only GitHub Actions workflow `.github/workflows/new-supabase-production-readiness.yml` আছে; এটি `NEW_SUPABASE_DB_URL` GitHub secret দিয়ে exact target ref, Session Pooler identity, database metadata ও migration history inspect করার জন্য। এতে production write নেই। Run output এখনো পাওয়া/যাচাই হয়নি।
- বিকল্প full-stack development/deployment path হিসেবে Replit integration-এর সংযোগ প্রস্তাব করা হয়েছে; এটি এখনো connected/authorized নয়। Replit connection নিশ্চিত না হওয়া পর্যন্ত এর কোনো project access বা deploy হয়েছে বলে ধরা যাবে না।
- Replit বা অন্য backend-এ স্থানান্তর করলে Supabase Auth identities, PostgreSQL schema/data, RLS, Storage, Edge Functions, secrets, scheduled jobs এবং domain/PWA configuration পরিকল্পিতভাবে migrate ও test করতে হবে। শুধু hosting বদলালে Login/Auto Work সমস্যার সমাধান হয় না।
- ব্যবহারকারীর Auto Work Plan Policy অপরিবর্তিত: Automatic Work সব role-এর জন্য; একজন নির্দিষ্ট Admin Free entitlement পাবে এবং Paid Plan-ও কিনতে পারবে; Members কেবল active paid plan-এ কাজ করবে। Enforcement server-side।
- এই audit/alternative discovery-তে কোনো production database write, Auth user provisioning, Edge Function deployment বা Login activation করা হয়নি।

### Next action
1. Replit connection confirm হলে existing GitHub repo `rakib12301111-droid/master-world-vip` import করা যায় কি না inspect; নতুন blank app বানিয়ে পুরোনো কাজ বাদ দেওয়া যাবে না।
2. একই সময়ে GitHub Actions read-only diagnostic run output সংগ্রহ করতে হবে।
3. Existing Supabase target accessible হলে সেটিই বজায় রেখে implement; না হলে migration plan, backup/export and restore validation ছাড়া backend switch নয়।
4. Backend implementation, Auth/JWT/role and plan acceptance tests pass না হওয়া পর্যন্ত login release disabled থাকবে।


## 24. ১ ডিসেম্বর ২০২৬ — Readiness workflow diagnostic correction

- Read-only workflow .github/workflows/new-supabase-production-readiness.yml-এ psql meta-command escape দ্বিগুণ ছিল; GitHub Actions shell-এ তা সঠিকভাবে কার্যকর না হওয়ার ঝুঁকি ছিল।
- সংশোধন করা হয়েছে: psql-এর \\gset, \\if, \\else, \\endif এখন single-backslash meta-command।
- Commit: de0a1aa1139f8c39ee7dc440d049c830c6e11a25
- এই পরিবর্তন কেবল diagnostic workflow-এর syntax; কোনো database connection/write, migration apply/repair, Edge Function deploy, Auth provisioning বা login release করেনি।
- পরবর্তী যাচাই: এই commit-এর পর workflow run-এর বাস্তব result/log পরীক্ষা করতে হবে। বর্তমান connector-এ workflow dispatch/list-run action পাওয়া যায়নি; তাই শুধু commit তৈরি হওয়াকে workflow pass বলা যাবে না।
- Replit connector দিয়ে App search-এ MASTER WORLD VIP app পাওয়া যায়নি; Replit create attempt requires_active_subscription-এ ব্যর্থ হয়েছে। নতুন replacement app তৈরি করা হয়নি। বিদ্যমান GitHub repository-ই source of truth।
- Production release blockers অপরিবর্তিত: Supabase target access denied/empty project listing, live OWNER/ADMIN/MEMBER acceptance tests NOT RUN, dashboard routing incomplete, anon key not configured, Auto Work plan/queue/worker backend not implemented on this clean-rebuild branch। Login ও Auto Work production activation বন্ধ থাকবে।


---

## 24. ১ ডিসেম্বর ২০২৬ — Role Dashboard Routing ও Privacy Source Update

### বাস্তব GitHub পরিবর্তন
Branch: `clean-rebuild-master-world-vip`

- `app/shared/auth.js`: role-gate সফল হলে একই role-এর `dashboard.html`-এ route করে; role mismatch হলে sign-out বাধ্যতামূলক।
- `app/shared/dashboard.js`: Dashboard load-এ Supabase session পুনরায় যাচাই এবং server-side `role-gate` call; role/user mismatch হলে sign-out ও login-এ ফেরত।
- `app/owner/dashboard.html`, `app/admin/dashboard.html`, `app/member/dashboard.html`: তিনটি পৃথক dashboard scaffold তৈরি; প্রতিটি panel-এ backend integration pending স্পষ্ট।
- `app/shared.css`: responsive dashboard layout।
- তিনটি login page থেকে prefilled ব্যক্তিগত email সরানো হয়েছে।
- `tests/auth-security-source-check.mjs`: role dashboard route, session guard, sign-out এবং login email privacy assertion যোগ।
- `tests/role-acceptance.md`: source-level status আপডেট।

### নিরাপত্তা ও যাচাইয়ের সীমা
- Login release flag এখনও `false`, anon/publishable key এখনও blank; তাই কোনো login চালু হয়নি।
- Supabase target project `arjgfuerunsxkonfkord`-এ connector access এখনও প্রমাণিত নয়; কোনো Production migration, Edge Function deploy বা Auth provisioning করা হয়নি।
- Dashboard page-গুলো UI scaffold মাত্র; order/task/plan/wallet/payment/worker data বা action live নয়।
- Auth security source-check workflow `app/**` বা `tests/**` পরিবর্তনে push trigger হওয়ার কথা; Run result না দেখা পর্যন্ত PASS বলা যাবে না।
- Replit search-এ `MASTER WORLD VIP` নামে কোনো editable existing App পাওয়া যায়নি; নতুন আলাদা Replit App তৈরি করা হয়নি।
- পরবর্তী ধাপ: source-check Run result পরীক্ষা; তারপর target Supabase read-only diagnostic ও live Auth/role validation access সমাধান। এরপরেই plan entitlement ও work control-plane migration design finalize হবে।


### Follow-up verification — ১ ডিসেম্বর ২০২৬
- Dashboard/auth UI source commits: `f968660d862094618362afd0768f3881ccb6d8f3`, `6df7f89ac0243e314e5da9bee73de4fd95794216`, `c60abbe934f47d0daa9c54c114ff1005932d851b`, `29f0d826d7e282bf7baedb3bcb0bce3358d66a06`, `26c78162bc77ae01f044f63e6be30ff25246ae50`, `48d89edf5911a0cec38abc49d30898f6b064be6f`, `c288d26c31f6070660166a7c707bc3bc7c591f90`, `a3ec035ecaad004cf3226d586f72ea41680f9f26`, `75fa1d05a65c43d44b668a9482264352b200fd53`, `d91a830165715dfc2f418dd2006c6b920f0820a2`.
- Auth Security Source Checks Run #? ID `46494068654`: **success**; job `source-security` and source validation step succeeded. This validates source assertions only, not live Auth or Supabase behavior. Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46494068654
- Production Readiness Diagnostic Run ID `46494286069`: **failure**; GitHub connector returned no job records, so exact failing step/reason could not be established from available logs. No evidence of any Production write. Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46494286069
- Diagnostic workflow updated at commit `d383b68a498d00fc45955f47f8ce815e5b2e0af0` to correct psql meta-command escaping and invoke Supabase CLI through `npx`; nevertheless its run failed and needs diagnosis before relying on it.
- Supabase connector recheck against target `arjgfuerunsxkonfkord` still returned Permission Denied. No migration, Auth provisioning, Edge Function deploy, or Production database write was performed.
- Replit search returned no existing editable App named MASTER WORLD VIP; no separate Replit App was created.


## 25. ১ ডিসেম্বর ২০২৬ — Failed Run Triage ও Production Readiness Diagnostic PASS

### Latest successful read-only diagnostic
- Run #24 / ID `46494970042`: **SUCCESS**.
- Link: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46494970042
- Commit: `55661963e76720f37d3c224224da0fd26809276e`.
- Exact project guard passed for `arjgfuerunsxkonfkord`; secret connection host, username, port 5432 and database `postgres` were validated without printing secret contents.
- PostgreSQL client install passed.
- Read-only database metadata and migration-history inspection passed.
- Supabase CLI install passed.
- `supabase migration list --remote` passed.
- Workflow performed no DDL/DML, migration repair/apply, Auth provisioning, or Edge Function deployment.
- This confirms the GitHub Actions secret can reach the expected target and that the diagnostic/CLI migration-history comparison completed. It does NOT mean migrations have been applied, Auth works, or the live role tests passed. Full output rows are available in the GitHub Actions run log.

### Failed-run cleanup classification
- Earlier Production Readiness runs #1–23 included repeated failures while the diagnostic workflow was being edited; the most recent old runs returned zero jobs, consistent with workflow-level failure before a job ran. They are superseded by successful Run #24, not individually retried against obsolete workflow snapshots.
- Earlier Auth Security source-check failures #16–19 were from intermediate commits during test updates. Current source validation subsequently passed at Run ID `46494068654`: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46494068654
- Do not rerun obsolete commits just to change their historical status. The relevant current-source replacement checks are successful.
- No failed Production run was allowed to mutate the database.

### Remaining release blockers
- Live Supabase Auth OWNER/ADMIN/MEMBER sign-in, deployed role-gate verification and permission acceptance tests remain NOT RUN.
- Current target database migration history has now been inspected, but no migration has been applied.
- Backup artifact from prior run #46485769904 is encrypted and exists in history, but an actual restore test against an isolated target and current backup-artifact availability must be rechecked before any production migration.
- Plan entitlement, order/task control-plane, queue/worker, wallet, payment verification and settlement backend remain to be implemented and tested; dashboard cards are UI scaffolding only.
- Production login remains disabled; no user should be told that real earning or 24/7 execution is active.
- Supabase connector UI access may still show Permission Denied; GitHub Actions DB secret connectivity is now independently verified for the exact project.
- Next safe work: retrieve/record diagnostic run output and migration list, revalidate/restore-test encrypted backup in an isolated environment, then build and test the next migration set in disposable PostgreSQL before any Production approval gate.


## 26. ১ ডিসেম্বর ২০২৬ — Backup Restore ও Remote Migration Log-এর গভীর যাচাই

### Backup Run #46485769904 — artifact ও restore ফল
- Workflow run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46485769904
- Artifact ID: `15407799243`, নাম `master-world-vip-new-encrypted-db-backup`, আকার 2,091 bytes; ১ ডিসেম্বর যাচাইয়ে expired=false, মেয়াদ ৭ ডিসেম্বর ২০২৬।
- SHA-256: `97f5f06dcefdc4404fee020b32eb48264ce5823193fbb946f5218c55160e637d`.
- Job-এর backup/export, encryption, isolated local Supabase restore, checksum এবং artifact upload step SUCCESS।
- Restore log-এ decrypted bundle checksum verified এবং restore command সফল; কিন্তু শেষে **Restored public table count: 0**।
- বর্তমান workflow-এর assertion ছিল `test "$RESTORED_TABLES" -ge 0`, ফলে শূন্য table-ও PASS হয়েছে। তাই এই run-কে কার্যকর application-data restore acceptance বলা যাবে না। Restore gate এখনো **NOT ACCEPTED / INCONCLUSIVE**।
- পরবর্তী backup workflow-তে non-empty public table/schema assertion এবং প্রত্যাশিত row-count যাচাই বাধ্যতামূলক করতে হবে; source DB-তে সত্যিই কোনো public app table না থাকলে আগে তা স্পষ্টভাবে নির্ণয় করতে হবে।
- Backup scope Supabase-managed Auth/Realtime/Storage platform data অন্তর্ভুক্ত করে না; এই সীমা বজায় থাকবে।

### Run #46494970042 — exact remote migration inspection
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46494970042
- Job SUCCESS; target guard-এ project ref `arjgfuerunsxkonfkord` যাচাই হয়েছে।
- Live DB read-only query: database `postgres`, connected role `postgres`, PostgreSQL `17.12`; `supabase_migrations` schema ও `schema_migrations` table অনুপস্থিত।
- CLI migration comparison-এ local `20261130120000` migration pending এবং remote version ফাঁকা দেখিয়েছে। কোনো migration history repair বা apply করা হয়নি।
- Remote connection output-এ pooler endpoint `aws-1-ap-southeast-2.pooler.supabase.com:5432` দেখিয়েছে। Secret প্রকাশ করা হয়নি।
- অর্থাৎ target database এখনো migration-history initialized নয়; Production migration apply/repair করা যাবে না যতক্ষণ না restore/data state ও migration baseline আলাদা করে যাচাই করা হয়।

### Release gate সিদ্ধান্ত
- Backup artifact পাওয়া গেছে; কিন্তু 0 public table restore হওয়ায় restore acceptance **BLOCKED**।
- Remote migration history অনুপস্থিত; local secure-role migration pending।
- Live OWNER/ADMIN/MEMBER Auth ও role permission test এখনো NOT RUN।
- Production migration, Auth provisioning, Edge Function deployment এবং Login activation করা হয়নি।
- পরবর্তী নিরাপদ কাজ: backup workflow-তে zero-table false-pass বন্ধ করা; target-এর public schema/table inventory এবং backup contents non-secret summary-তে বের করা; তারপর isolated restore test-এ table + row-count match প্রমাণ করা।
- Entitlement/Auto Work backend-এর migration source ও disposable tests তৈরি করা যেতে পারে, কিন্তু Production apply/launch নয়। Free entitlement এক নির্দিষ্ট owner-allowlisted Admin UUID-তে সীমাবদ্ধ; অন্য Admin নয়; Member কেবল verified active Paid Plan-এ কাজ পাবে।


## ১ ডিসেম্বর ২০২৬ — Continuation checkpoint (fresh rebuild branch)

### Published repository / backup evidence (main branch only)
- Legacy published Pages workflow verification latest Run `46500332428` SUCCESS: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46500332428 . This confirms the existing main-branch static site release only; it does not deploy this fresh rebuild branch or prove Supabase Auth.
- Target-locked backup Run `46497984182` SUCCESS; exact target ref guard was enforced. Source and restored public table count were both 0; row-count comparison therefore verifies only an empty public schema. Encrypted artifact ID `15415172798`, 313,551 bytes, expiry 2027-02-28. R2 upload skipped because the four R2 secrets are not configured. No application tables/data recovery is proven.
- Main-branch Supabase static readiness Run `46499138930` executed after workflow repair but failed its readiness script: current main lacks `20261123100000_work_earn_job_board.sql`, `20261126100000_earning_project_registry.sql`, and `20261126110000_project_automation_engine.sql`; legacy migration workflow coverage parser also needs review. Do not port legacy migrations blindly into this fresh rebuild.

### External app access read-back
- Both connected Supabase links returned an empty project list. The target project `arjgfuerunsxkonfkord` is not visible through the current OAuth connections; no live schema/Auth/Edge Function operation was attempted.
- Railway account connection is available, but workspace has zero projects. No new Railway project, service, database or bucket was created because that could create billing/resource impact and the user asked to continue the existing app.

### Fresh rebuild remains the authoritative new implementation path
- This branch is the clean OWNER/ADMIN/MEMBER rebuild. Keep its user_roles model and role-gate function; do not import legacy main-branch role helpers or legacy migration chain without explicit compatibility review.
- Current source: secure role foundation migration `20261130120000_secure_role_auth_foundation.sql`, JWT-validated role-gate, per-role dashboard scaffolds. Login remains disabled; live Auth/role acceptance tests NOT RUN.
- Auto Work policy is recorded in `docs/AUTO_WORK_PLAN_ACCESS_POLICY_BN.md`; entitlement schema, exact one-Admin Free allowlist, paid-plan payment verification, customer-funded order intake, queue/worker, commission and wallet settlement backend are not yet implemented in this fresh branch.
- Required user policy to implement exactly: only one Owner-designated ADMIN Auth UUID may receive Free; all other Admins and all Members have no Free; Members require an active verified Paid Plan; every access path (API/order/assignment/claim/submit/scheduler/queue/worker/retry/webhook/settlement/payout) must enforce the same server-side entitlement. Commission policy is 35% for high-volume/USD automatic work and 20% for ordinary BDT work; never create earnings without accepted real customer work and settled customer funds.
- Do not seed any Admin UUID, plan price/quota, provider credential or payment rail by guessing. Free-plan quota, paid plan prices/durations, designated Admin Auth UUID and provider integration remain unconfigured inputs.

### Next implementation sequence
1. Reconnect the Supabase account that owns `arjgfuerunsxkonfkord`; read-only project list/get must pass first.
2. Create and disposable-test the fresh-branch entitlement foundation, then customer-funded order/queue/worker phases; preserve worker OFF and production migration gate CLOSED.
3. Provision three separate test Auth users and run positive/negative OWNER/ADMIN/MEMBER login/RPC/RLS tests before enabling login.
4. Configure R2 credentials in GitHub Actions and verify upload + object read-back before calling off-site backup complete.
5. Only after source and staging acceptance: review migration preview and separately request Production apply authorization. No live database change has been made by this checkpoint.


## ১ ডিসেম্বর ২০২৬ — Auto Work Entitlement Foundation (source + disposable CI)

### Implemented on `clean-rebuild-master-world-vip`
- Migration `supabase/migrations/20261201090000_work_entitlement_foundation.sql` adds server-only `owner_work_config` and `work_entitlements` tables.
- Exactly one designated Admin Free Plan is enforced by the owner-controlled UUID, ADMIN role check, positive configured quota, and partial unique index.
- Members cannot receive ADMIN_FREE; other Admins cannot receive ADMIN_FREE. Free entitlement is not seeded because the owner-designated Auth UUID and quota have not been supplied/configured.
- Paid entitlement requires non-empty unique payment reference plus payment_verified_at. Duplicate payment reference is rejected by database uniqueness. The grant function is service_role-only and must only be called after a trusted payment provider webhook has independently verified settlement/signature.
- Browser roles have no SELECT/INSERT/UPDATE/DELETE grants on entitlement/config tables; RLS is enabled and forced.
- `supabase/functions/work-access-gate/index.ts` authenticates the JWT with auth.getUser, looks up the caller's server-side role, verifies the one-Admin allowlist or verified Paid entitlement, and denies users with no eligible plan. Supabase config sets `verify_jwt = true` for this function.
- This Edge Function is an entitlement read/check only. It does NOT create jobs, reserve/decrement quota atomically, verify provider webhooks, assign customer orders, run tasks, credit wallets, or pay members. No worker is deployed or activated.

### Test evidence
- Auth/Auto Work source check Run `46501876626` passed both jobs:
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46501876626
  - Source-security: PASS.
  - Disposable PostgreSQL 17: PASS.
  - SQL assertions confirmed exactly one configured Free Admin, verified Paid Member, rejection of Member Free Plan, rejection of other Admin Free Plan, rejection of unverified Paid Plan, rejection of duplicate payment reference, and no client access to entitlement/config tables. Existing role-map and profile RLS assertions also passed.
- Target-guarded migration preview Run `46501675246` passed:
  https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46501675246
  - Target DB connection host: `aws-1-ap-southeast-2.pooler.supabase.com:5432`; username/project ref guard passed.
  - Only pending migration listed: `20261201090000_work_entitlement_foundation.sql`.
  - Command was `supabase db push --dry-run --remote=...`; no migration was applied.
- Later run `46502015796` is the follow-up validation after Supabase config update; check its final disposable-postgres job result before treating the newest commit as fully green.
- Supabase config validation run `46502015623` was in progress at this handover update; inspect final result.

### Explicitly incomplete / do not claim complete
- Target Supabase Project is not visible to either connected Supabase OAuth link. No live migration, Auth user creation, Edge Function deployment, live role login or live entitlement test occurred.
- Owner-designated Admin Auth UUID and free quota are not configured. Paid plan prices, durations and quotas are not defined.
- No payment provider has been connected; no signed webhook verification or payment settlement pipeline exists. The SQL paid-grant function is privileged internal plumbing, not proof of a real payment.
- No customer order intake/funding/escrow, order acceptance, task queue, atomic quota reservation, worker executor, job result verification, wallet ledger settlement, 35% USD / 20% BDT commission distribution, refund reserve, or payout implementation is included in this entitlement foundation.
- The access gate explicitly warns that job creation must atomically reserve quota and verify customer-funded order state. It is not an Auto Work runtime.
- No Production migration, live user data change, plan grant, payment, worker run or payout was executed.

### Next engineering phases (still required)
1. Complete signed payment webhook verification for the chosen merchant provider and only then call the privileged Paid grant function.
2. Implement customer-funded order intake, customer payment settlement, anti-replay order idempotency, order lifecycle and assignment.
3. Implement atomic quota reservation and job claim/submit transitions, task-type allowlist, worker kill switch, bounded retries, timeout/resource quotas and auditable job output verification.
4. Implement append-only double-entry BDT/USD ledgers, distinct 35% USD/high-volume and 20% ordinary BDT commission paths, refund reserve and payout approval.
5. Add disposable integration tests for direct API/queue/worker bypass, plan expiry/refund/suspension, concurrency, duplicate webhooks, customer funding, wallet idempotency and payout safety.
6. Only after Supabase owning-account access and backup/restore readiness: deploy Edge Functions to staging, provision isolated OWNER/ADMIN/MEMBER test Auth users, run real login/RLS/RPC and end-to-end staging tests. Production migration and login release remain closed.

- Follow-up validation completed successfully: Run `46502015796` (both source-security and disposable PostgreSQL 17 jobs PASS) and Run `46502015623` (Supabase CLI config validation PASS). Handover commit `4825d7a029e21f02b87ea7149dcbed66ddb076c8` records the implementation and scope limits.


## ১ ডিসেম্বর ২০২৬ — Alternate Supabase access diagnostic (read-only)

- Both connected Supabase OAuth links expose only organization `MASTER-WORLD-VIP-STAGING` (organization ID `ptylctclxanruaabqahi`) and return an empty project list.
- Direct `get_project(arjgfuerunsxkonfkord)` through the second Supabase link returned Permission Denied.
- Added GitHub workflow `.github/workflows/supabase-target-access-diagnostic.yml` to test the existing GitHub Actions `SUPABASE_ACCESS_TOKEN` without printing the token and request only the exact target project from Supabase Management API.
- Diagnostic Run `46502897209`: failed with HTTP 401 from Supabase Management API. The GitHub secret exists (non-empty) but the token was rejected; no response body or token value was printed. This does not establish whether the token is expired, revoked, malformed, or belongs to another Supabase account.
- No project was created, no org billing was initiated, no SQL was run, no migration applied, and no Edge Function deployed.
- Diagnostic workflow: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46502897209
- Latest diagnostic commit: `bd4beff159e2cbc192701d8f3da82f703acc6d71`.

### Exact remaining access requirement
Reconnect the Supabase account that owns project ref `arjgfuerunsxkonfkord` to the Supabase connector, OR replace the GitHub Actions `SUPABASE_ACCESS_TOKEN` secret with a valid Personal Access Token from that same owning account (do not paste it in chat). After replacement, rerun the read-only diagnostic first. The existing `NEW_SUPABASE_DB_URL` can only support SQL connectivity/dry-run and does not grant Supabase Management API access or Auth/Edge Function deployment permission.

### Production remains blocked
The earlier target-guarded dry-run and disposable SQL tests remain green, but neither is a live staging acceptance test. Do not apply migration, provision Auth users, deploy Edge Functions, accept payments, or start workers until the exact target is visible and live staging tests pass.

## ১ ডিসেম্বর ২০২৬ — GitHub Secret replacement reported (verification pending)

- User shared the GitHub Actions Secrets page showing repository secret `SUPABASE_ACCESS_TOKEN` with “Last updated: now”. This confirms the secret entry was updated in GitHub UI, but does not independently verify the stored value or whether Supabase accepts it.
- The user-created token was exposed in the chat transcript. Security recommendation: revoke that exposed token in Supabase and use a newly generated token, entered directly into GitHub Secrets without sharing it in chat.
- The read-only diagnostic workflow is `.github/workflows/supabase-target-access-diagnostic.yml`; it checks the exact project ref `arjgfuerunsxkonfkord` through Supabase Management API and suppresses token/response details.
- Updating a GitHub Secret does not itself start the workflow. Next step: manually run the workflow using GitHub Actions → “MASTER WORLD VIP Supabase Target Access Diagnostic (Read Only)” → Run workflow on branch `clean-rebuild-master-world-vip`, then inspect the run result.
- Direct workflow page: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/supabase-target-access-diagnostic.yml
- No diagnostic result after the secret update is yet verified. Do not claim Supabase access is restored. No migration, Auth provisioning, Edge Function deployment, production change, payment, or worker activation has been performed.
- Production migration gate remains CLOSED.


## ১ ডিসেম্বর ২০২৬ — Auto Work Free Admin security hardening (source-only)

### মালিকের token status
- ব্যবহারকারী নিজে Supabase token scope/permission ১০০% সম্পূর্ণ দেখেছেন বলে নিশ্চিত করেছেন। এই user-confirmed তথ্য গ্রহণ করা হলো; token value চাওয়া বা পুনরায় rotate করার নির্দেশ দেওয়া হচ্ছে না।
- Token scope সম্পূর্ণ হওয়া আর প্রতিটি API permission বাস্তবে সফল হওয়া আলাদা বিষয়। নতুন permission workflow-এর নির্দিষ্ট Run/log না দেখা পর্যন্ত Database Read/Edge Functions Read PASS লেখা হবে না।

### Source review-এ পাওয়া নিরাপত্তা-ঝুঁকি ও সংশোধন
- Fresh rebuild branch-এর `20261201090000_work_entitlement_foundation.sql`-এ designated Free Admin পরিবর্তনের privileged RPC আগে `service_role`-এ execute grant পেত এবং `p_actor_user_id` caller-supplied ছিল; function নিজে verified OWNER session enforce করছিল না।
- এটি harden করা হয়েছে: `auth.uid()` অবশ্যই থাকতে হবে, supplied actor UUID JWT subject-এর সঙ্গে মিলতে হবে, এবং সেই authenticated subject-এর server-side `public.user_roles` role অবশ্যই `OWNER` হতে হবে। RPC execute grant এখন `authenticated`-এ, কিন্তু OWNER check ব্যর্থ হলে কোনো পরিবর্তন হবে না।
- Paid entitlement grant RPC service-role only রাখা হয়েছে; payment webhook/settlement integration এখনো implemented নয়।

### GitHub commits (branch: clean-rebuild-master-world-vip)
- Migration hardening: `9d7efb3581eaa157041db97ad8fe22814f3f2a9b`
- Disposable SQL test update: `84a1f43eec811cd69c17c3ccdc5cbe1b31020be9`
- Static source assertions: `fc380974851e7ffb8a8b9a56ab432aba0da53319`
- Additional non-OWNER spoofing negative test: `934145ab063abc7257bc6f6fe70aa167893ec766`
- CI workflow: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/auth-security-source-check.yml

### Source read-back verification
- GitHub থেকে workflow, migration, static test ও disposable SQL test পুনরায় fetch করে যাচাই করা হয়েছে: migration path-এ push/PR হলে CI trigger হবে; OWNER JWT match এবং OWNER role check আছে; Free Admin RPC authenticated role-এ execute grant পায়; disposable test-এ non-OWNER actor spoofing reject assertion আছে।
- Commit status endpoint এই নতুন commit-এর জন্য কোনো status ফেরত দেয়নি; Actions run ID/job logs এখনো স্বাধীনভাবে পাওয়া যায়নি। তাই এই পরিবর্তনের SQL/CI test PASS দাবি করা হচ্ছে না।
- Test execution কেবল GitHub Actions-এর disposable PostgreSQL 17 service-এ হবে; Supabase live project-এ কোনো migration apply বা data write নয়।

### অপরিবর্তিত সীমা
- Designated Free Admin UUID এখনো configure/seed করা হয়নি।
- OWNER/ADMIN/MEMBER live Auth user, UUID mapping, role-gate deploy ও login tests এখনো NOT VERIFIED।
- Member Paid Plan entitlement payment verification-এর পরই হবে; payment provider webhook, real customer order funding, task queue/worker, wallet settlement/commission live নয়।
- Production migration, Edge Function deploy, live login enable ও payout HOLD।

### পরবর্তী ধাপ
1. CI Run-এর actual result ও disposable SQL test logs যাচাই।
2. CI PASS হলে একই branch-এ worker/API entitlement enforcement ও atomic quota reservation tests যোগ করা; customer-funded order verification ছাড়া job execute নয়।
3. Supabase project read permission নিশ্চিত হলে remote schema/migration inventory read-back; Production apply এখনো পৃথক approval ও backup/restore gates-এ বন্ধ।


## ১ ডিসেম্বর ২০২৬ — CI Run status audit (result এখনও অনির্ধারিত)

- Audit target: security test commit `934145ab063abc7257bc6f6fe70aa167893ec766` এবং handover commit `4afa16dd751ec7c28ec5a6c2536bd77f15ffb18a`।
- GitHub combined commit-status lookup—দুই commit-এর ক্ষেত্রেই status list খালি ফেরত দিয়েছে।
- Available workflow-run lookup wrapper কেবল pull-request-triggered runs ফেরত দেয়; দুই commit-এর জন্য সেখানেও কোনো run ফেরেনি। এটি push-triggered Actions run নেই—এমন প্রমাণ নয়।
- GitHub Actions UI / workflow run ID / job logs এই audit-এ পাওয়া যায়নি। ফলে কোনো run FAILED, CANCELLED, SKIPPED বা SUCCESS হয়েছে—কোনোটিই নিশ্চিত করা যাচ্ছে না। CI result: NOT VERIFIED (PASS/FAIL নয়)।
- পরবর্তী যাচাই: Actions → workflow `auth-security-source-check.yml` → branch `clean-rebuild-master-world-vip`-এর সাম্প্রতিক run খুলে প্রতিটি job/step ও disposable PostgreSQL 17 log পরীক্ষা। Run না থাকলে workflow file-এর push trigger এবং branch filter যাচাই করে নতুন commit push/Run workflow দিয়ে test চালাতে হবে; failed হলে আগে log দেখে নির্দিষ্ট root cause ঠিক করতে হবে।
- CI PASS না হওয়া পর্যন্ত worker/queue বা wallet settlement implementation-কে tested/production-ready বলা যাবে না। Source-only design/test work করা যেতে পারে; real customer order/payment, worker activation, Supabase migration, Edge deploy ও payout HOLD থাকবে।


### অতিরিক্ত trigger-path review
- Workflow-এ `workflow_dispatch` চালু আছে এবং `push` path filter-এ `tests/disposable-role-auth-sql-test.sh` অন্তর্ভুক্ত নেই। তাই শুধু ওই SQL test script বদলানো commit `934145a` নিজে push-triggered run চালাবে না।
- Static source test commit `fc380974851e7ffb8a8b9a56ab432aba0da53319`-এ `tests/auth-security-source-check.mjs` পরিবর্তিত হয়েছিল, যা workflow-এর push path filter-এ আছে। সেটি trigger হওয়ার কথা; তবে actual run result এখনো পাওয়া যায়নি।
- পরবর্তী সংশোধন: disposable SQL test script-কে push/PR path filter-এ যোগ করা এবং branch `clean-rebuild-master-world-vip` থেকে workflow_dispatch দিয়ে একটি পূর্ণ run চালানো। এরপর source-security ও disposable-postgres—দুই job-ই SUCCESS কি না, এবং SQL log-এর শেষ PASS lines পরীক্ষা করতে হবে।


### ১ ডিসেম্বর ২০২৬ — CI trigger path fix (source-only)
- Workflow path filter-এ `tests/disposable-role-auth-sql-test.sh` যোগ করা হয়েছে, যাতে disposable SQL test script পরিবর্তনেও push/PR security workflow trigger হয়।
- Commit: `dcb5e71b2caf4da496f3e13d939b7a0c7d47081b` (branch: `clean-rebuild-master-world-vip`)।
- এই commit-এ workflow file নিজেই পরিবর্তিত হওয়ায় push trigger হওয়ার কথা; কিন্তু commit status lookup ও available PR-only workflow-run lookup এখনো কোনো result দেয়নি। Actual Actions run ID/log না পাওয়া পর্যন্ত CI status NOT VERIFIED থাকবে।
- Run link: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/auth-security-source-check.yml

## 10. ১ ডিসেম্বর ২০২৬ — OWNER/ADMIN/MEMBER Role Mapping ব্যর্থতার সংশোধন

### যাচাইকৃত ব্যর্থতার কারণ
- Workflow: `.github/workflows/verify-role-gmail-mapping.yml`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46531904989
- Gmail Secret validation ধাপ সফল হয়েছিল।
- Read-only database check ব্যর্থ: `public.user_roles` টেবিলটি `NEW_SUPABASE_DB_URL`-এর target database-এ নেই।
- সংশ্লিষ্ট migration source repository-তে আছে: `supabase/migrations/20261130120000_secure_role_auth_foundation.sql`।
- এই migration source-only; এটি target database-এ apply হয়নি। তাই Auth/RBAC table অনুপস্থিত। এটি Gmail password failure নয়।
- Run log-এ নিশ্চিত করা হয়েছে: কোনো database change হয়নি।

### Workflow diagnostic update
- Commit: `81d3eb0b8641876a8fa2e8e1e158167118d40d18`
- নতুন Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46533813954
- নতুন Run-এর Gmail Secret validation ধাপ সফল; database step নির্দিষ্টভাবে `ROLE FOUNDATION NOT INSTALLED` দেখিয়েছে।
- এই ফলাফল নতুন diagnostic code-এর কার্যকারিতা নিশ্চিত করে; database table তৈরি হয়েছে বা role verification PASS হয়েছে—এমন নয়।
- File: `.github/workflows/verify-role-gmail-mapping.yml`
- পরিবর্তন:
  - OWNER, ADMIN, MEMBER-এর জন্য পৃথক status তৈরি: `AUTH_USER_MISSING`, `ROLE_ROW_MISSING`, `ROLE_MISMATCH`, `OK`।
  - Role table অনুপস্থিত হলে নির্দিষ্ট migration filename উল্লেখ করে failure দেখাবে।
  - কোনো email value বা secret value log-এ প্রকাশ করবে না।
  - সব পরীক্ষা read-only থাকবে; কোনো schema বা role row তৈরি/পরিবর্তন করবে না।

### পরবর্তী বাধ্যতামূলক ধাপ
1. Backup recoverability ও restore test পুনরায় নিশ্চিত করতে হবে।
2. `20261130120000_secure_role_auth_foundation.sql` disposable PostgreSQL-এ পরীক্ষা এবং migration dry-run ফল যাচাই করতে হবে।
3. Production apply-এর আগে আলাদা স্পষ্ট অনুমোদন বাক্য `APPLY-MASTER-WORLD-VIP-MIGRATIONS` প্রয়োজন।
4. অনুমোদন ছাড়া `NEW_SUPABASE_DB_URL` target-এ migration apply, `user_roles` table create, Auth user create বা role row insert/update করা যাবে না।



## ১ ডিসেম্বর ২০২৬ — নতুন Supabase সংযোগ ও Migration Preview পুনরায় যাচাই

### GitHub Actions Run #13
- Workflow: `.github/workflows/new-supabase-migration-preview.yml`
- Run ID: `46592328999`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46592328999
- Commit: `872304398676368528a790a9b923763db19c4853`
- Branch: `clean-rebuild-master-world-vip`
- Overall conclusion: `success`; উভয় job ও তাদের সব ধাপ সফল।

### Target-guarded live database dry-run — PASS
- GitHub Secret `NEW_SUPABASE_DB_URL` non-empty ছিল এবং log-এ secret value mask করা হয়েছে।
- Workflow-এর project config ref `arjgfuerunsxkonfkord` এবং URI username `postgres.arjgfuerunsxkonfkord` guard পাস করেছে।
- Session Pooler hostname: `aws-1-ap-southeast-2.pooler.supabase.com:5432`; database: `postgres`। (Host/region-টি Run log থেকে নেওয়া; project ref guard আলাদাভাবে পাস করেছে।)
- Supabase CLI v3-তে `--dry-run` ও `--remote` flag যাচাই হয়েছে।
- Remote database-এ CLI সংযোগ করে pending migration তালিকা পড়েছে; কমান্ড `supabase db push --dry-run --remote="$NEW_SUPABASE_DB_URL"` সফল।
- Log স্পষ্টভাবে বলেছে: `DRY RUN: migrations will not be pushed to the database.`
- Pending migration:
  1. `20261130120000_secure_role_auth_foundation.sql`
  2. `20261201090000_work_entitlement_foundation.sql`
- কোনো Production migration apply হয়নি; Supabase Auth user বা role row তৈরি হয়নি।

### Disposable PostgreSQL 17 validation — PASS
- Job: `Disposable PostgreSQL 17 migration and RLS validation`
- Migration দুটি কেবল disposable PostgreSQL 17-এ apply করে পরীক্ষা করা হয়েছে।
- PASS assertions:
  - Member Free Plan grant প্রত্যাখ্যান।
  - Non-OWNER কর্তৃক OWNER actor UUID spoofing প্রত্যাখ্যান।
  - Designated Admin ছাড়া অন্য Admin Free Plan প্রত্যাখ্যান।
  - Unverified payment এবং duplicate payment reference প্রত্যাখ্যান।
  - Browser/authenticated role থেকে Work entitlement data read/write বন্ধ।
  - Authenticated client থেকে `public.user_roles` read বন্ধ।
  - Profile ownership reassignment RLS দ্বারা প্রত্যাখ্যান।
- এটি disposable test evidence; Live Supabase schema-তে migration applied বা live Auth/RBAC চালু হয়েছে—এমন প্রমাণ নয়।

### বর্তমান অবস্থা ও নিরাপদ পরবর্তী কাজ
- **Database connection + remote migration preview: PASS.**
- **Live `public.user_roles` table, OWNER/ADMIN/MEMBER mapping, Auth accounts এবং login permissions: NOT INSTALLED / NOT VERIFIED** — কারণ দুটি migration এখনও pending এবং apply করা হয়নি।
- Supabase Dashboard-এর আগের screenshot-এ “Last migration: No migrations” এবং “Last backup: No backups” দেখা গিয়েছিল; এই Run backup তৈরি বা Supabase-managed backup নিশ্চিত করেনি।
- পরবর্তী কাজ: Production-এর বর্তমান schema compatibility যাচাই, recoverable backup ও isolated restore-এর বর্তমান প্রমাণ নিশ্চিত করা, তারপর আলাদা approval gate বিবেচনা। Backup/restore readiness ও live schema compatibility প্রমাণ ছাড়া Production apply নয়।
- Production migration-এর জন্য exact পৃথক অনুমোদন বাক্য `APPLY-MASTER-WORLD-VIP-MIGRATIONS` বাধ্যতামূলক। এই Run বা সাধারণ “আপডেট করুন” অনুরোধ সেই অনুমোদন নয়।


## ১ ডিসেম্বর ২০২৬ — নতুন Project encrypted backup/restore Run শুরু

- Workflow: `.github/workflows/new-supabase-encrypted-backup-restore.yml`
- Trigger fix: push branch list-এ `clean-rebuild-master-world-vip` যোগ করা হয়েছে; আগে শুধু `main` branch-এ push trigger ছিল।
- Supabase CLI dump invocation সংশোধন: remote connection-এর জন্য `--remote` বদলে `--db-url "$NEW_SUPABASE_DB_URL"` ব্যবহার।
- Commit: `eb5659f42cd2fed192a119ce3ee64afd1b0d8db0`
- Run ID: `46592729144`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46592729144
- প্রাথমিক step ফল: protected input/target/passphrase validation PASS; Supabase CLI installation PASS।
- সর্বশেষ status: `in_progress`; Export roles/schema/data step চলমান। Encryption, isolated restore, artifact upload এখনো PASS নয়।
- Scope: encrypted backup শুধুমাত্র application `public` schema/data এবং roles dump; Supabase-managed Auth/Realtime/Storage সম্পূর্ণ backup নয়।
- Production-এ কোনো migration/schema write করা হয়নি। Run শেষ না হওয়া পর্যন্ত backup/restore readiness: NOT VERIFIED।


## ১ ডিসেম্বর ২০২৬ — Encrypted Backup/Restore PASS এবং Live Schema Read-only Audit

### Encrypted application database backup — PASS
- Workflow Run #6: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46592729144
- Run ID: `46592729144`; commit: `eb5659f42cd2fed192a119ce3ee64afd1b0d8db0`; overall conclusion: `success`।
- প্রতিটি ধাপ SUCCESS: protected input/target validation, Supabase CLI install, roles dump, public schema/data export, AES-256-CBC + PBKDF2 encryption, isolated local restore, checksum verification, restored row-count comparison, local DB stop এবং artifact upload।
- Restore log-এর স্পষ্ট ফল: `PASS: encrypted application backup decrypted, checksums verified, and public-schema restore completed.`
- গুরুত্বপূর্ণ সীমাবদ্ধতা: source DB-তে public table count 0 এবং isolated restore-এ `Restored public table count: 0`। তাই pipeline/recoverability procedure একটি empty application schema-র ক্ষেত্রে কাজ করেছে; বাস্তব application table/data backup হিসেবে এখনো কিছু সংরক্ষিত হয়নি।
- Artifact: `master-world-vip-new-encrypted-db-backup`; Artifact ID `15460026917`; size 2,123 bytes; SHA-256 `1ebaea2390a2df34ca37290f9b4a0aba038350631228fd6be19ae0c6d81d9e8b`; expiry 2026-12-08.
- Scope: Postgres roles + application public schema/data only. Supabase Auth users, Realtime, Storage objects/buckets, project settings are not included. This is not a Supabase-managed backup.

### Live target schema compatibility — Read-only PASS
- Workflow: `.github/workflows/new-supabase-live-schema-readonly.yml`
- Final Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46593328501
- Run ID: `46593328501`; commit: `46756b3d37f8e71c90feed2d16c56df08d991e87`; conclusion: `success`.
- Target guard matched exact new project ref `arjgfuerunsxkonfkord`; DB session reported `transaction_read_only = on`.
- Live inventory:
  - `auth.users`: table exists.
  - `public.user_roles`: MISSING.
  - `public.profiles`: MISSING.
  - Expected OWNER, ADMIN, MEMBER emails: all `AUTH_USER_MISSING`; no corresponding Auth accounts currently exist.
  - `supabase_migrations.schema_migrations`: MISSING in the inspected database.
  - No existing profiles/user_roles columns, constraints, RLS or policies to conflict with the proposed fresh foundation migration because both public tables are absent.
- No SQL writes, Auth users, role rows or migrations were created by this workflow.
- First read-only inventory attempt failed only because it directly queried absent `supabase_migrations.schema_migrations`; query was changed to safe `to_regclass` existence check. Final corrected run #4 passed.

### Supabase Management API access — STILL BLOCKED
- Read-only target-access diagnostic was retried after the reported token update: Run https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46502897209, attempt 5.
- Token secret presence check: PASS; exact target project listing: FAIL, HTTP 403.
- This confirms the current `SUPABASE_ACCESS_TOKEN` secret is present but does not have Management API access to list the target project. Secret value was not printed or exposed.
- Direct PostgreSQL Session Pooler connection using `NEW_SUPABASE_DB_URL` does work for guarded read-only SQL and migration dry-run. Management API 403 does not block SQL preview, but it blocks using that API for Auth admin/project management.

### Current actual state
- Encrypted export/decrypt/isolated restore pipeline: PASS, but source application public schema is empty (0 tables); do not call this a populated app backup.
- Latest migration preview: PASS, no apply; two migrations remain pending.
- Live schema compatibility audit: PASS, read-only; `user_roles` and `profiles` absent, all three Auth users absent.
- Live OWNER/ADMIN/MEMBER mapping and login permissions: NOT INSTALLED.
- No Production migration or Auth account creation performed.
- Next required action: obtain explicit separate migration approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS` after reviewing that the current target is empty. Then apply only the reviewed foundation migration to the exact new project, verify table/RLS creation, and use a secure owner-controlled Auth invitation/password setup. Do not create passwords in chat or log credentials.
- Before treating backup gate as sufficient for a populated app, rerun encrypted backup/restore after application tables/data are created and require restored table/row counts to match nonzero source counts.


## ১ ডিসেম্বর ২০২৬ — Follow-up: Read-only Audit পুনরায় যাচাই এবং বাধার অবস্থা

- Corrected Live Schema Read-only workflow final Run #5: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46593328501 — `completed/success`; run steps all PASS.
- Earlier successful read-only run #3 (workflow commit `349f05b52bfa572ae79a0e9b58e5f212277ee357`) checked the three expected role emails against `auth.users`: OWNER, ADMIN, MEMBER all `AUTH_USER_MISSING`. Email values were not printed. The workflow was subsequently tightened to keep all schema inspection transactions read-only and to require all three Gmail secrets.
- Current live facts remain: `auth.users` relation exists; `public.user_roles` and `public.profiles` do not exist; no OWNER/ADMIN/MEMBER Auth account exists. Migration history relation `supabase_migrations.schema_migrations` was not found by the audit. Do not infer migration state from that alone; the prior guarded Supabase CLI dry-run against exact target reported two pending migrations.
- The initial corrected schema audit and the later fully read-only audit both completed successfully. No production database writes or Auth user creation were made.
- Existing migration source reviewed: `20261130120000_secure_role_auth_foundation.sql` creates a role table referencing `auth.users`, locks it behind RLS/service_role, and creates owner-only profile policies. It does not create Auth users or role rows. `20261201090000_work_entitlement_foundation.sql` creates additional work-entitlement objects and references `public.user_roles`; it should not be applied until the role foundation exists and its order is verified.
- Management API diagnostic: `SUPABASE_ACCESS_TOKEN` secret exists but Supabase Management API responds HTTP 403. Do not print/replace token in logs. This prevents management API project listing but does not prevent guarded PostgreSQL Session Pooler read-only access.
- Safe progress completed: added `.github/workflows/new-supabase-live-schema-readonly.yml`; corrected its absent migration-history lookup and made schema inventory read-only; added role-email Auth existence checks without exposing email addresses; updated this handover.
- Remaining blocker for live changes: owner has not yet supplied the exact separate approval string `APPLY-MASTER-WORLD-VIP-MIGRATIONS`. General permission to continue safe checks is not equivalent. Therefore do not apply either migration, create `public.user_roles`, or create Auth accounts until the exact approval is supplied.
- Additional Auth provisioning requirement: a secure Supabase Auth Admin API credential for the NEW project (service-role secret stored only in GitHub Actions or a trusted server) must be available; do not use the Management API token as a substitute, do not insert rows directly into `auth.users`, and never request or print passwords/keys in chat. Current secret inventory is not visible to this integration, so presence of a NEW-project service-role secret is unverified.
- Backup caveat remains: encrypted dump/restore pipeline passed but the source public schema had 0 tables and restored 0 tables. After the application schema/data is populated, rerun and require nonzero matching table/row counts before treating the backup gate as representative of a live application backup.


## ১ ডিসেম্বর ২০২৬ — Owner-approved foundation migrations applied; populated backup/restore PASS

### Explicit approval and Production migration
- Owner supplied exact approval in chat: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`.
- Applied through target-guarded GitHub Actions workflow on `clean-rebuild-master-world-vip`, only after fresh target dry-run and disposable PostgreSQL 17 migration/RLS tests passed.
- Final workflow run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46594686835
- Run ID: `46594686835`; final conclusion: `success`; triggering commit `5df337773b60e08bdaf894db44ae46cc2ad3333a`.
- Exact migrations applied successfully:
  1. `20261130120000_secure_role_auth_foundation.sql`
  2. `20261201090000_work_entitlement_foundation.sql`
- Apply log confirms both migration filenames and Supabase CLI completion. Final live post-check completed in a read-only transaction.

### Live database post-migration verification — PASS
- Exact target guard matched project ref `arjgfuerunsxkonfkord`; read-only session reported `transaction_read_only = on`.
- Four tables now exist: `public.user_roles`, `public.profiles`, `public.owner_work_config`, `public.work_entitlements`.
- RLS enabled and forced on all four tables.
- Grants verified:
  - `authenticated` cannot read `user_roles`; `service_role` can.
  - `authenticated` can read/update own-profile table under RLS.
  - `authenticated` cannot read `work_entitlements`.
- Live row counts: `user_roles=0`, `profiles=0`, `owner_work_config=1`, `work_entitlements=0`.
- Migration history confirms both approved versions applied.
- No Auth users or role rows were seeded by migration. OWNER/ADMIN/MEMBER accounts and mappings remain NOT CREATED.

### Populated encrypted backup and isolated restore — PASS
- Post-migration workflow run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46594955278
- Run ID: `46594955278`; final conclusion: `success`.
- Export, encryption, isolated restore, checksums, row-count diff, database stop, and artifact upload all succeeded.
- Restored public table count: `4` (non-zero).
- The restore step's `diff -u` comparing source and restored per-table row counts passed, confirming row counts match exactly.
- Artifact: `master-world-vip-new-encrypted-db-backup`; ID `15461052782`; size 4,923 bytes; SHA-256 `48f0112f0caa3d80e4ab289dd505041be90ccb5e8bec8260e4db23d0a7fe224f`; expiry 2026-12-08.
- Scope remains roles + public schema/data only; Auth users, Realtime, Storage objects/buckets and project settings are not included.

### Remaining blocker — Auth Admin credential not configured
- Read-only workflow: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46595160077 — `completed/success`.
- Diagnostic explicitly reported `AUTH_ADMIN_CREDENTIAL_MISSING`: neither `NEW_SUPABASE_SECRET_KEY` nor legacy service-role secret was available to the workflow.
- All three expected addresses still return `AUTH_USER_MISSING`; no Auth API write was attempted.
- Next action: Owner must add the new project's secret API key as GitHub Actions repository secret named `NEW_SUPABASE_SECRET_KEY`. Retrieve it from Supabase Dashboard → Settings → API Keys → Secret API keys (the `sb_secret_...` key). Add it only at GitHub repository Settings → Secrets and variables → Actions. Never paste it in chat, source files, or browser code.
- The diagnostic workflow has been updated to use the new `sb_secret_...` key through the `apikey` header, or legacy `service_role` JWT through its legacy auth headers; it checks only HTTP status and prints no key or user data.
- After the secret is added, rerun the read-only Auth Admin check. If accepted, use server-side Admin invitation emails for OWNER/ADMIN/MEMBER, then write role mappings only for the returned Auth UUIDs and verify them. Invited users must accept their emails and set their own passwords; do not create or share passwords in chat.
- Supabase Management API HTTP 403 remains; direct Session Pooler SQL works and has already applied the reviewed migrations. Management API access is not required for the next Auth Admin step if the project secret API key is supplied.

### Approval workflow cleanup
- Consumed one-time approval marker and removed the superseded standalone apply workflow after successful run.
- The primary migration workflow is now named `New Supabase Migration Preview and Approved Apply`; its apply job is gated by the exact approval phrase in the triggering commit message and the marker file, and by successful dry-run/disposable validation.
- No further Production migrations should be applied without a fresh separate owner approval.


## ১ ডিসেম্বর ২০২৬ — Read-only Auth Admin Credential PASS (Run #7)

- Workflow: `.github/workflows/new-supabase-live-schema-readonly.yml`
- Commit: `3582ac10ca60d2b7383d4cba339660eecc7a1548`
- Run #7 ID: `46599330743`; conclusion: `success`.
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46599330743
- Job ID: `142476278992`; job conclusion: `success`.
- Auth Admin credential result: `PASS: project-scoped Auth Admin API credential accepted; no user data fetched or printed.`
- This confirms the GitHub Actions secret `NEW_SUPABASE_SECRET_KEY` is accepted by the new project's Auth Admin API. Secret value was not read into this handover or printed.
- Read-only role status remains:
  - OWNER: `AUTH_USER_MISSING`
  - ADMIN: `AUTH_USER_MISSING`
  - MEMBER: `AUTH_USER_MISSING`
- The workflow performed no Auth create/invite, no role-row insert/update, and no Production database write. A green run confirms the diagnostic completed; it does not mean the three accounts exist.
- Next operation is the owner-controlled Auth Admin invitation of the three confirmed role emails, followed by role-row assignment using only the returned Auth UUIDs and read-only verification. This is an external account/service change and must not be started until the owner gives separate explicit approval to send the three invitation emails and create the corresponding Auth accounts. Invited users set their own passwords; no passwords are generated or disclosed by ChatGPT.
- No additional Production migration is needed for this step. The existing four-table/RLS foundation remains applied and verified.

## ১ ডিসেম্বর ২০২৬ — Auth Account Provisioning পরবর্তী নির্দেশ

- প্রকল্প-মালিকের নির্দেশ: OWNER, ADMIN ও MEMBER Auth account তৈরি এবং invitation পাঠানোর পরবর্তী কাজটি এই Handover ফাইলে ধরে রাখতে হবে; পরবর্তী কাজের ধারাবাহিকতা এখান থেকেই চালাতে হবে।
- Auth Admin credential check Run #7-এ PASS করেছে (Run ID: `46599330743`)।
- বর্তমান read-only ফল: OWNER, ADMIN ও MEMBER — তিনটিই `AUTH_USER_MISSING`; কোনো account বা invitation এখনো তৈরি হয়নি।
- পরবর্তী বাস্তব ধাপ: তিনটি নিশ্চিত role email-এ Supabase Auth Admin API দিয়ে invitation পাঠানো, invitation থেকে তৈরি Auth UUID-গুলোর সঙ্গে যথাক্রমে OWNER/ADMIN/MEMBER role mapping তৈরি, তারপর read-only verification।
- নিরাপত্তা-গেট: এই বার্তার অর্থ Handover-এ কাজটি নথিভুক্ত রাখার নির্দেশ; invitation পাঠানো বা Auth account তৈরি করার অনুমোদন নয়। কারণ এগুলো বাস্তব account/service পরিবর্তন। কাজ শুরু করার আগে প্রকল্প-মালিকের আলাদা স্পষ্ট অনুমোদন নিতে হবে। Password ব্যবহারকারী নিজে invitation গ্রহণের পর সেট করবেন; কোনো password বা secret Handover-এ রাখা যাবে না।
- কোনো নতুন Production migration প্রয়োজন নেই; বিদ্যমান চারটি foundation table ও RLS ইতিমধ্যে apply এবং verify করা হয়েছে।

## ১ ডিসেম্বর ২০২৬ — Auth Provisioning Workflow প্রস্তুত (Run এখনো হয়নি)

- নতুন guarded workflow যোগ করা হয়েছে: `.github/workflows/provision-new-supabase-role-accounts.yml`
- Commit: `138a3c05cd1ce5547580aca6321132cd70811d4d`
- Commit URL: https://github.com/rakib12301111-droid/master-world-vip/commit/138a3c05cd1ce5547580aca6321132cd70811d4d
- Workflow URL: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/provision-new-supabase-role-accounts.yml
- Workflow-এ নতুন project ref `arjgfuerunsxkonfkord`, Session Pooler URI, `sb_secret_` key type, তিনটি পূর্বনির্ধারিত unique role email এবং Auth API থেকে ফেরত UUID যাচাই করা হয়।
- অনুপস্থিত Auth user-এর জন্য invitation পাঠায়; আগে থেকে থাকা matching Auth user থাকলে duplicate invitation না পাঠিয়ে তার UUID পুনর্ব্যবহার করে।
- `public.user_roles`-এ exact OWNER/ADMIN/MEMBER mapping তৈরি করে; ভিন্ন role-এর existing mapping নীরবে overwrite করে না।
- শেষে read-only query দিয়ে তিনটি role mapping এবং authenticated বনাম service_role database privilege boundary পরীক্ষা করে।
- কোনো password, invitation token, secret, email address বা UUID workflow log-এ প্রকাশ করার কথা নয়।
- **সতর্কতা: এই workflow commit-এর পর এখনো কোনো Actions run পাওয়া যায়নি।** তাই Auth invitation পাঠানো, account তৈরি, role mapping—কোনোটিই এখনো সফল বলে গণ্য করা যাবে না। Run ID নেই।
- Workflow চালানোর লিংক: উপরের Workflow URL খুলে **Run workflow** → branch `clean-rebuild-master-world-vip` → **Run workflow**। Run শেষ হলে job log ও live read-back যাচাই না করে PASS বলা যাবে না।

### Login Permission — এখনো সম্পূর্ণ নয়

- `supabase/functions/role-gate/index.ts` source-এ JWT validation ও server-side role lookup আছে; কিন্তু Supabase connector-এর project access বর্তমানে permission denied, তাই Edge Function deploy/read-back করা যায়নি।
- `app/shared/auth.js`-এ `authReleaseEnabled` false/অনুপস্থিত থাকলে login ইচ্ছাকৃতভাবে disabled থাকে। নিরাপত্তার জন্য live gate tests শেষ না হওয়া পর্যন্ত এটি disabled থাকবে।
- invitation গ্রহণ করে প্রত্যেক ব্যবহারকারী নিজে password সেট না করা পর্যন্ত password sign-in-এর end-to-end পরীক্ষা সম্ভব নয়।
- পরবর্তী login release gate: Edge Function deploy ও live positive/negative role tests; OWNER/ADMIN/MEMBER-এর invite acceptance-এর পর প্রত্যেকের আলাদা sign-in ও role mismatch denial পরীক্ষা। এগুলো না হওয়া পর্যন্ত Login Permission **PENDING**।

## ১ ডিসেম্বর ২০২৬ — Auth invitation আংশিক ফলাফল ও rate-limit বাধা

- Provisioning workflow প্রথম Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46602917356
- প্রথম Run-এর live log নিশ্চিত করেছে: OWNER এবং ADMIN-এর Auth account তৈরি হয়েছে এবং invitation পাঠানো হয়েছে।
- MEMBER invitation request-এ Supabase Auth API HTTP `429` দিয়েছে। Error body log-এ প্রকাশ করা হয়নি।
- প্রথম Run-এর invite step ব্যর্থ হওয়ায় role-mapping এবং permission-verification steps **SKIPPED** হয়েছে। তাই এখনো তিনটি role mapping সম্পন্ন হয়নি।
- Retry-safe workflow পরিবর্তন: commit `92445ebcae09471b0b4601fcf0f9b2f9217c3ae7`; 429 হলে bounded backoff retry যোগ করা হয়েছে। এটি আগে তৈরি OWNER/ADMIN account পুনরায় invite না করে বিদ্যমান matching Auth user reuse করে।
- Retry Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46603137986 — সর্বশেষ handover update-এর সময় invite step `in_progress`; চূড়ান্ত ফলাফল এখনো পাওয়া যায়নি।
- Supabase official Auth testing guidance অনুযায়ী hosted built-in email service-এর project-wide hourly email limit আছে; limit শেষ হলে 429 ফেরত আসে। Built-in email service কেবল organization team-member email-এ পাঠাতে পারে। সব role email-এ নির্ভরযোগ্য invitation পাঠাতে Custom SMTP প্রয়োজন হতে পারে। Reference: https://supabase.com/docs/guides/auth/testing-auth-flows
- **নিরাপত্তা নির্দেশ:** OWNER/ADMIN-এর invitation ইতিমধ্যে পাঠানো হয়েছে; তাদের invitation পুনরায় পাঠাবেন না। MEMBER-এর জন্য rate-limit reset বা Custom SMTP setup নিশ্চিত না করে বারবার invite retry করবেন না।
- পরবর্তী অবস্থা যাচাই: retry Run-এর final result পড়ুন; তারপর তিনটি Auth user read-only check করুন; সব UUID ঠিক হলে তবেই exact role mapping লিখুন ও privilege test চালান। Login remains disabled until role-gate deployment and live positive/negative login tests complete.

## ১ ডিসেম্বর ২০২৬ — OWNER/ADMIN mapping verified; MEMBER rate-limited

- Final partial verification Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46603563253
- Job conclusion: `success`; this success is explicitly **PARTIAL**, not completion of all three roles.
- Auth step logs: OWNER and ADMIN accounts were reused (their invitations had already been sent in Run `46602917356`); MEMBER invite was deferred after Auth Admin API HTTP `429`.
- Role mapping step: OWNER and ADMIN mappings were written and read back successfully.
- Live read-only results: `OWNER|OK`, `ADMIN|OK`, `MEMBER|AUTH_USER_MISSING`.
- Database privilege boundary: `PERMISSION_CHECK|PASS` — authenticated clients cannot read/insert/update `public.user_roles`; service_role has the required access.
- **No MEMBER Auth account/invitation or role mapping exists yet.** Do not mark the three-role provisioning task complete.
- The workflow is idempotent for the two existing accounts. After the built-in email quota resets, or Custom SMTP is configured, run it again; it should reuse OWNER/ADMIN and attempt only the missing MEMBER invitation before mapping and verifying all three.
- App Login Permission is still pending: invitees must accept invitations and set their own passwords; the `role-gate` Edge Function must be deployed; then live OWNER/ADMIN/MEMBER positive and role-mismatch negative sign-in tests must pass. Keep `authReleaseEnabled` disabled until all of these pass.
- Latest workflow code includes rate-limit deferral, exact role mapping, and a read-only permission check. Current workflow commit: `73842df2bec8384e023458ab6cf66343c6343771`.



## ১ ডিসেম্বর ২০২৬ — TinyFish ছাড়া Supabase যাচাইয়ের বিনামূল্যের বিকল্প

- ১ ডিসেম্বর ২০২৬: Supabase Dashboard যাচাইয়ের জন্য ব্যবহৃত তৃতীয়-পক্ষের browser automation service-এর Wallet Balance অপর্যাপ্ত হওয়ায় automation শুরু হয়নি। কোনো অর্থ প্রদান করা হয়নি এবং Supabase project/settings/database-এ কোনো পরিবর্তন হয়নি।
- **বিনামূল্যের বিকল্প:** তৃতীয়-পক্ষের Wallet ব্যবহার না করে প্রকল্প-মালিক নিজে Supabase Dashboard-এ গিয়ে নতুন project `MASTER-WORLD-VIP-NEW` (ref: `arjgfuerunsxkonfkord`) নির্বাচন করবেন। এরপর Project Settings → API Keys থেকে শুধু Project URL এবং Publishable key-এর উপস্থিতি/ধরন যাচাই করা যাবে। Secret API key, database password, access token বা OTP কখনো চ্যাটে পাঠানো যাবে না।
- Ref থেকে প্রত্যাশিত URL-এর গঠন: `https://arjgfuerunsxkonfkord.supabase.co`। এটি project ref-ভিত্তিক প্রত্যাশিত URL; Dashboard থেকে এই মুহূর্তে live read-back করা হয়নি। Publishable Key-এর সঠিক value-ও এই যাচাইয়ে পাওয়া/পড়া হয়নি।
- ব্যবহারকারী চাইলে Secret API Key সম্পূর্ণ ঢেকে রেখে Dashboard-এর Project URL ও Publishable Key-এর নাম/ধরন দেখা যায় এমন screenshot দিতে পারেন; screenshot-এ কোনো secret বা ব্যক্তিগত তথ্য থাকা যাবে না। বিকল্পভাবে কেবল project ref এবং key prefix/type জানালেই হবে—সম্পূর্ণ key পাঠানোর প্রয়োজন নেই।
- GitHub Actions/Worker secret-এ থাকা key-এর value কখনো log, commit বা handover-এ প্রকাশ করা যাবে না। কেবল secret-presence ও format যাচাইয়ের workflow চালানো হলে তা value না দেখিয়ে ফলাফল দিতে হবে; তবে secret name আগে repository settings/workflow-এ নিশ্চিত করতে হবে।
- **বর্তমান অবস্থা: PENDING — Dashboard URL/Publishable Key live verification হয়নি।** এই নথি আপডেট করা মানে Supabase credentials যাচাই সম্পন্ন হয়েছে—এমন নয়।
- পরবর্তী একমাত্র পদক্ষেপ: বিনামূল্যে Supabase Dashboard থেকে Project URL ও Publishable Key-এর type যাচাই; তারপর প্রয়োজনে non-secret diagnostic এবং read-only Worker configuration check। কোনো Production write, migration, Auth invite বা deployment এই কাজের অংশ নয়।


## ১ ডিসেম্বর ২০২৬ — OWNER/ADMIN/MEMBER পুনরায় যাচাই ও Supabase Dashboard বাধা

- প্রকল্প-মালিকের ১ ডিসেম্বর ২০২৬-এর নির্দেশ: বিনামূল্যের বিকল্পে Supabase যাচাই এগিয়ে নেওয়া এবং OWNER, ADMIN, MEMBER account/role কাজ সম্পন্ন করার চেষ্টা করা। এই নির্দেশকে Auth invitation ও role provisioning-এর জন্য পৃথক অনুমোদন হিসেবে গণ্য করা হয়েছে; Production migration বা public deployment-এর অনুমোদন নয়।
- সর্বশেষ provisioning workflow Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46603563253
- Job ID: `142490660637`; job conclusion `success`, কিন্তু role result **PARTIAL**।
- Job log সরাসরি যাচাই:
  - OWNER: Auth account আগে থেকেই পাওয়া গেছে; existing account reuse; `OWNER|OK`।
  - ADMIN: Auth account আগে থেকেই পাওয়া গেছে; existing account reuse; `ADMIN|OK`।
  - MEMBER: Auth Admin API HTTP `429`; invitation স্থগিত; `MEMBER|AUTH_USER_MISSING`।
  - `PERMISSION_CHECK|PASS`: authenticated client-এর `public.user_roles` read/insert/update privilege নেই; service_role-এর প্রয়োজনীয় access আছে।
- কোনো MEMBER Auth account বা MEMBER role mapping তৈরি হয়নি। 429 সীমা অতিক্রম করার জন্য বারবার invite retry করা হবে না; Auth email quota reset বা Custom SMTP কার্যকর হওয়া প্রয়োজন। OWNER/ADMIN-কে পুনরায় invite করা হয়নি।
- Job-এর শেষ informational step-এ “Auth invitations and role mappings are complete” লেখা থাকলেও তা আগের read-only ফলের সঙ্গে অসামঞ্জস্যপূর্ণ। প্রকৃত ফল নির্ধারণে `OWNER|OK`, `ADMIN|OK`, `MEMBER|AUTH_USER_MISSING` এবং `PARTIAL` warning-ই authoritative।
- Supabase connector-এর দুইটি সংযুক্ত account (`MASTER WORLD VIP` ও `Primary`) থেকে project listing চালানো হয়েছে; উভয় ক্ষেত্রেই `projects: []` ফেরত এসেছে। ফলে এই connector দিয়ে Dashboard project/key read-back করা যায়নি।
- প্রত্যাশিত project URL-এর গঠন `https://arjgfuerunsxkonfkord.supabase.co`; এটি project ref থেকে গঠিত, কিন্তু Dashboard থেকে live যাচাই নয়। Publishable Key-এর live value/type এখনো যাচাই হয়নি। কোনো key value চ্যাটে চাওয়া বা প্রকাশ করা হবে না।
- TinyFish Wallet top-up করা হয়নি; বিনামূল্যের বিকল্পই বজায় থাকবে। Supabase project/database settings-এ এই যাচাইয়ের কারণে কোনো পরিবর্তন করা হয়নি।
- **বর্তমান অবস্থা:** OWNER mapping PASS; ADMIN mapping PASS; MEMBER Auth + mapping PENDING (HTTP 429); Supabase Project URL/Publishable Key Dashboard verification PENDING; password sign-in ও role-gate live end-to-end tests PENDING।
- পরবর্তী নিরাপদ ধাপ: Supabase Dashboard-এ নতুন project নির্বাচন করে Project URL ও Publishable Key-এর type যাচাই (Secret API key আড়াল/অপ্রকাশিত রাখতে হবে); MEMBER invitation কেবল email rate-limit reset বা Custom SMTP ready হলে retry; তারপর mapping ও live role checks পুনরায় যাচাই। Login release flag disabled থাকবে যতক্ষণ না role-gate deploy ও positive/negative sign-in tests PASS করে।


## ১ ডিসেম্বর ২০২৬ — MEMBER HTTP 429-এর প্রকৃত ধাপ ও নিরাপদ সমাধান

- Run `46603563253`-এর decoded job log আরও নির্দিষ্টভাবে পরীক্ষা করা হয়েছে। OWNER ও ADMIN account খুঁজে পাওয়ার পর MEMBER-এর জন্য `findUser(email)` চালানোর সময় `GET /auth/v1/admin/users?page=1&per_page=1000` অনুরোধে HTTP 429 এসেছে। তাই এই run-এ MEMBER invite POST request পর্যন্ত পৌঁছায়নি।
- **Root cause:** এই evidence অনুযায়ী তাৎক্ষণিক বাধাটি Supabase Auth Admin API user-list request rate limit। এটি MEMBER-এর email/password বা `user_roles` constraint ভুল প্রমাণ করে না। Custom SMTP সাধারণত outgoing email delivery/SMTP quota সমস্যায় সহায়ক; কিন্তু এই নির্দিষ্ট GET Admin API 429-এর নিশ্চিত সমাধান নয়।
- **প্রথম নিরাপদ সমাধান:** একই user-list endpoint-এ বারবার request না পাঠিয়ে কিছু সময় বিরতি দিয়ে একবার পুনরায় চেষ্টা করা। Retry-এর আগে workflow-এ MEMBER-only path করা হবে, যাতে OWNER/ADMIN আবার query/invite না হয়।
- **আরও ভালো workflow পরিবর্তন:** Auth Admin API দিয়ে পুরো user-list paginate করার বদলে Session Pooler-এর মাধ্যমে read-only `auth.users` query করে MEMBER-এর নির্দিষ্ট email-এর existing UUID আছে কি না যাচাই করা। UUID পাওয়া গেলে শুধু exact MEMBER mapping insert/upsert করা; UUID না থাকলে তখনই একবার Admin invite endpoint ব্যবহার করা। Auth API invite-ও 429 দিলে থামবে, loop/retry storm করবে না। `auth.users` read access ব্যবহার করতে হবে শুধু server-side protected GitHub Actions secret দিয়ে; UUID/email log-এ প্রকাশ নয়।
- MEMBER UUID না থাকলে database-এ শুধু role row বানিয়ে Auth account তৈরি হয়েছে বলে দেখানো যাবে না। Auth account invitation/creation সফল হওয়ার পরই role mapping হবে।
- এই মুহূর্তে কোনো নতুন invite retry, database write বা workflow dispatch করা হয়নি। OWNER/ADMIN mapping অপরিবর্তিত।


## ১ ডিসেম্বর ২০২৬ — MEMBER-only Auth lookup workflow implementation

- Workflow source updated: `.github/workflows/provision-new-supabase-role-accounts.yml`.
- Implementation commit: `6a6d034291c803810542df3e5e3c25acd87aabb2`.
- New behavior: PostgreSQL Session Pooler দিয়ে `auth.users`-এ শুধু নির্দিষ্ট MEMBER email exact-match lookup; পুরো Auth Admin user list pagination সরানো হয়েছে।
- Auth account পাওয়া গেলে invitation বাদ দিয়ে পাওয়া UUID-তে শুধু MEMBER role mapping করা হবে। OWNER/ADMIN role mapping write step থেকে বাদ।
- Auth account না থাকলে MEMBER-এর জন্য একবার invitation POST; HTTP 429 হলে একই run-এ retry নয়, কোনো role row তৈরি নয়; final read-only verification-এ MEMBER missing/partial দেখাবে।
- Duplicate exact-email result, invalid UUID/email, বা existing different role conflict হলে workflow নিরাপদে থামবে।
- Live workflow run automatically triggered by the source push: Run `46704522144`, Job `142846861961`. Initial status: `in_progress`; input validation step passed. Database lookup, MEMBER invite/mapping, and final verification outcomes are not yet confirmed at this handover edit.
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144
- Job: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144/job/142846861961
- Important: source commit is complete; MEMBER account/role is not declared complete until this live run reports `MEMBER|OK` and subsequent real invitation acceptance/password login tests pass.


## ১ ডিসেম্বর ২০২৬ — MEMBER Auth account ও role live verification result (Run #8)

- Live GitHub Actions Run #8 সফল: `46704522144`; Job `142846861961`; source commit `6a6d034291c803810542df3e5e3c25acd87aabb2`.
- Exact MEMBER email দিয়ে `auth.users` direct database lookup-এ বিদ্যমান Auth account পাওয়া গেছে; তাই invitation পাঠানো হয়নি এবং 429 retry হয়নি।
- MEMBER UUID দিয়ে শুধু `public.user_roles`-এ MEMBER mapping insert/verify হয়েছে; log: `MEMBER: role mapping stored and verified.`
- Final read-only live DB result: `OWNER|OK`, `ADMIN|OK`, `MEMBER|OK`; `PERMISSION_CHECK|PASS`.
- Conclusion: Auth account existence + exact MEMBER role mapping verified. OWNER/ADMIN mapping unchanged by this MEMBER-only write step.
- Remaining separate gates: member must accept/confirm the account and set a password before password sign-in can be proven; deploy the role-gate Edge Function and run live positive/negative role authorization tests; keep app auth release disabled until those pass. This workflow run does NOT prove end-to-end member login.
- Evidence: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144
- Job log: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144/job/142846861961


## ১ ডিসেম্বর ২০২৬ — MEMBER Login প্রস্তুতি পুনরায় যাচাই

- নিশ্চিত role assignment অপরিবর্তিত: OWNER `r94043908@gmail.com`; ADMIN `rakib12301111@gmail.com`; MEMBER `r01609066610@gmail.com`।
- GitHub Actions Run `46704522144`, Job `142846861961` পুনরায় read-back: সব ৯টি step `success`; logs-এ `OWNER|OK`, `ADMIN|OK`, `MEMBER|OK`, `PERMISSION_CHECK|PASS`।
- MEMBER-এর exact Auth account আগে থেকেই ছিল বলে workflow invitation পাঠায়নি: `MEMBER: existing Auth account confirmed; invitation skipped.` এটি email-confirmed status বা password readiness প্রমাণ করে না।
- `app/shared/auth.js` source read-back: `authReleaseEnabled === true`, Supabase URL ও anon key না থাকলে Login disabled থাকে; sign-in-এর পর `role-gate`-এ expected role ও user UUID যাচাই ব্যর্থ হলে sign-out করে।
- `supabase/functions/role-gate/index.ts` source আছে; কিন্তু Supabase connector-এর Edge Function list ও read-only SQL request-এ `permission denied` এসেছে। তাই deployed/live function status এবং MEMBER `email_confirmed_at` এই যাচাইয়ে পড়া যায়নি।
- **Login release PENDING এবং disabled-ই থাকবে।** এই যাচাইয়ে password reset/invitation resend, Edge Function deployment, production setting change বা live login test করা হয়নি।
- পরবর্তী ধাপ: Supabase project access পুনরুদ্ধার করে MEMBER email confirmation ও Edge Function deployment status read-only যাচাই; তারপর প্রয়োজন হলে password recovery এবং তিনটি account-এর পৃথক real sign-in, expected-dashboard ও cross-role denial tests। Password/OTP নেওয়া যাবে না।
- Evidence: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144
- Job: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144/job/142846861961


## ১ ডিসেম্বর ২০২৬ — Supabase connector permission-denied বিকল্প: read-only GitHub Actions audit

- Supabase connector-এর project-scoped read-only SQL এবং Edge Function list action-এ permission denied হওয়ায়, বিকল্প হিসেবে protected GitHub Actions Session Pooler connection ব্যবহার করে নতুন workflow যোগ করা হয়েছে: `.github/workflows/auth-readiness-audit.yml`।
- Workflow commit: `b7c0d410ae4124f04382b59c657ee8ec00ce0f2c`।
- Workflow URL: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/.github/workflows/auth-readiness-audit.yml
- এটি OWNER/ADMIN/MEMBER-এর Auth account existence, email confirmation, password credential presence, last sign-in existence এবং exact role mapping read-only পরীক্ষা করবে; ব্যক্তিগত email/UUID বা secret log করবে না।
- Workflow-এ কোনো invite, password reset, role write, auth release flag change বা deployment নেই।
- **গুরুত্বপূর্ণ:** এই নথি আপডেটের সময় workflow run-এর চূড়ান্ত ফল এখনো পাওয়া যায়নি। তাই MEMBER email confirmation, deployed role-gate status এবং বাস্তব login readiness এখনো অজানা/PENDING। Login release disabled-ই থাকবে।


## ১ ডিসেম্বর ২০২৬ — Auth Readiness Audit বাস্তব Run ফলাফল

- Workflow Run 46706247413 সম্পন্ন: success; Job 142853067572 (read-only-auth-audit) সম্পন্ন: success; পাঁচটি step-ই সফল।
- Workflow source commit: b7c0d410ae4124f04382b59c657ee8ec00ce0f2c।
- Protected connection validation PASS: Session Pooler endpoint সঠিক নতুন Supabase project arjgfuerunsxkonfkord-এ নির্দেশ করেছে; secret values log করা হয়নি।
- Read-only SQL result:
  - OWNER: EMAIL_CONFIRMED, PASSWORD_CREDENTIAL_EXISTS, SIGNIN_RECORDED, ROLE_OK।
  - ADMIN: EMAIL_NOT_CONFIRMED, PASSWORD_NOT_SET, NO_SUCCESSFUL_SIGNIN_RECORDED, ROLE_OK।
  - MEMBER: EMAIL_NOT_CONFIRMED, PASSWORD_NOT_SET, NO_SUCCESSFUL_SIGNIN_RECORDED, ROLE_OK।
- এই ফলাফল MEMBER-এর email confirmation না হওয়া এবং password credential না থাকার বিষয়টি নিশ্চিত করে। MEMBER-এর role mapping ঠিক আছে।
- Audit transaction read-only ছিল; কোনো invitation, password reset, role write, login setting change বা deployment হয়নি।
- Role Gate live deployment status এই workflow পরীক্ষা করেনি। Edge Function deployed কি না এবং বাস্তব authorization boundary এখনো unverified।
- Login release বন্ধ/PENDING থাকবে। ADMIN ও MEMBER-এর confirmation/password প্রস্তুতি, Role Gate deployment/readiness এবং তিনটি account-এর positive/negative live authorization tests সম্পন্ন না হওয়া পর্যন্ত Login চালু করা যাবে না।
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413
- Job logs: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413/job/142853067572


## ১ ডিসেম্বর ২০২৬ — Role Gate deployment read-only audit workflow যোগ

- নতুন workflow: `.github/workflows/role-gate-deployment-audit.yml`। Source commit: `884282a737951889044b46bb16d030fca391533a`।
- Workflow Supabase Management API-তে GET-only function-list request করে `role-gate` deployed কি না পরীক্ষা করবে; কোনো deploy, update, secret read-back, বা login release করবে না।
- প্রয়োজনীয় GitHub Actions secret-এর নাম: `NEW_SUPABASE_ACCESS_TOKEN`। Secret না থাকলে workflow `ROLE_GATE_STATUS=NOT_CHECKED` জানাবে; deployment সম্পর্কে কোনো অনুমান করবে না। Token value কখনো chat/log-এ দেওয়া যাবে না।
- Workflow URL: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/.github/workflows/role-gate-deployment-audit.yml
- Workflow source commit তৈরি হয়েছে; live run result এখনো যাচাই হয়নি।
- ADMIN ও MEMBER email confirmation/password setup এখনো বাকি; এই workflow সেগুলো পরিবর্তন করে না। Login release disabled/PENDING থাকবে যতক্ষণ না confirmation, Role Gate deployment, এবং positive/negative live authorization tests পাস করে।


# ২ ডিসেম্বর ২০২৬ — OWNER / ADMIN / MEMBER Runtime Login Gate Update

## বর্তমান সিদ্ধান্ত: LOGIN CLOSED — Runtime acceptance এখনো PASS নয়

### যাচাইকৃত প্রমাণ
- Role Gate Edge Function deploy এবং read-only deployment listing সফল: GitHub Actions Run [46883745098](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46883745098), commit `f82d801bfd3bad251e875e974fd732b24252499e`। Deploy success একা password login বা role isolation প্রমাণ করে না।
- New Supabase project-এ read-only Auth/role mapping check: OWNER=OK, ADMIN=OK, MEMBER=OK; authenticated role-table SELECT/INSERT/UPDATE privilege বন্ধ এবং service_role access যাচাই PASS: Run [46874617026](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46874617026)।
- Auth readiness audit Run [46706247413](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413): OWNER email confirmed, password credential exists, prior successful sign-in recorded; ADMIN ও MEMBER email unconfirmed, password credential not set, successful sign-in record নেই।

### বাকি বাধা
1. ADMIN ও MEMBER-কে তাদের নিজস্ব আমন্ত্রণ/ইমেইল নিশ্চিত করে নিজস্ব Password সেট করতে হবে। Password/OTP/recovery link/token কখনো ChatGPT বা repository-তে পাঠানো/রাখা যাবে না।
2. তিনটি account-এর প্রকৃত password sign-in বর্তমান deployed Role Gate-এর সঙ্গে end-to-end পরীক্ষা করতে হবে।
3. Positive tests: OWNER-এর Owner-only access, ADMIN-এর অনুমোদিত Admin access, MEMBER-এর Member-only access।
4. Negative tests: ADMIN ও MEMBER-এর Owner-only access denied; MEMBER-এর Admin access denied; অন্য Member-এর private data denied; forged role/self-escalation/impersonation denied; protected RPC/API এবং RLS enforcement যাচাই।
5. Password recovery, invalid/expired/reused recovery token এবং sign-out/session revocation acceptance test বাকি।

### নিরাপত্তা নির্দেশ
- DB-তে role row ঠিক থাকা বা password hash থাকা runtime authorization PASS নয়।
- সব positive ও negative runtime tests-এর redacted request/response evidence ছাড়া কোনো acceptance checkbox PASS করা যাবে না।
- Login release flag disabled থাকবে যতক্ষণ না সব আবশ্যিক পরীক্ষা PASS হয়।
- এই আপডেট কোনো production migration, role reassignment, wallet mutation বা referral payout অনুমোদন করে না।
- বিস্তারিত acceptance status: `tests/role-acceptance.md`; সর্বশেষ status update commit: `1dfc0b41eb3463535ec109afc7dcca6a29cd2482`।

### পরবর্তী নিরাপদ ধাপ
ADMIN ও MEMBER নিজ নিজ email invitation confirm করে password set করার পর protected GitHub Actions secret-এ credentials নিরাপদে provision করে read-only runtime acceptance workflow চালাতে হবে। কোনো password বা token log-এ print করা যাবে না।


## ২ ডিসেম্বর ২০২৬ — পরবর্তী পদক্ষেপ নিশ্চিতকরণ (১৮:৪৫ বাংলাদেশ সময়)

- বর্তমান release decision অপরিবর্তিত: **LOGIN CLOSED**।
- OWNER/ADMIN/MEMBER role mapping এবং database role-table permission check আগের যাচাইকৃত evidence অনুযায়ী PASS; Role Gate deployment/listing-ও PASS।
- OWNER-এর Auth email confirmed, password credential আছে এবং prior sign-in record আছে। ADMIN ও MEMBER-এর email এখনো confirmed নয় এবং password credential সেট হয়নি—সর্বশেষ read-only Auth audit Run [46706247413](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413)।
- **একমাত্র ব্যবহারকারী-পক্ষের prerequisite:** ADMIN ও MEMBER প্রত্যেকে নিজের Supabase Auth invitation/email নিজে confirm করে নিজের password set করবেন। Password, OTP, recovery link বা token কাউকে/ChatGPT-কে দেবেন না।
- এরপর protected GitHub Actions secret ব্যবহার করে credential values log না করে তিনটি account-এর real password sign-in এবং positive/negative role-isolation runtime acceptance চালাতে হবে। এই পরীক্ষা এখনো চালানো হয়নি।
- সব আবশ্যিক runtime test redacted evidence-সহ PASS না হওয়া পর্যন্ত app login release flag বন্ধ থাকবে। এই নথি আপডেট কোনো production migration, role change, wallet mutation বা referral payout অনুমোদন করে না।


## ২ ডিসেম্বর ২০২৬ — Invitation mailbox spot-check (১৮:৪৫+)

- Connected Gmail mailbox-এ Supabase sender থেকে `You've been invited` subject-এর invitation thread পাওয়া গেছে।
- একটি invitation `rakib12301111@gmail.com`-এ এসেছে (ADMIN-এর নথিভুক্ত email-এর সঙ্গে মেলে), তারিখ ২৮ নভেম্বর ২০২৬। এটি invitation delivery প্রমাণ করে; recipient নিজে accept/confirm করেছেন বা password set করেছেন—এটি প্রমাণ করে না।
- একই thread-এ আরেকটি invitation `rakib12301111+member@gmail.com`-এ এসেছে; কিন্তু বর্তমান role mapping-এ MEMBER-এর নথিভুক্ত email `r01609066610@gmail.com`। এই দুটি ঠিকানা এক নয়। Connected mailbox search-এ নথিভুক্ত MEMBER address-এ Supabase invitation পাওয়া যায়নি। Gmail plus-alias invitation-কে MEMBER account confirmation হিসেবে গণ্য করা যাবে না।
- নিরাপত্তার জন্য invitation URL/token handover-এ সংরক্ষণ বা প্রকাশ করা হয়নি এবং কোনো confirmation link খোলা হয়নি।
- পরবর্তী নির্দিষ্ট blocker: Supabase Auth-এ MEMBER-এর সঠিক mapped email যাচাই করে প্রয়োজন হলে শুধু ওই ঠিকানায় invitation পাঠাতে হবে; ADMIN recipient-কে নিজের mailbox থেকে বিদ্যমান invitation accept করতে হবে। এরপর প্রত্যেকে নিজে password set করবে।
- No password, OTP, recovery token, account role, login-release flag, production data, wallet বা referral state পরিবর্তন করা হয়নি। LOGIN CLOSED থাকবে।


## ২ ডিসেম্বর ২০২৬ — MEMBER invitation automation fix

- Existing .github/workflows/provision-new-supabase-role-accounts.yml was inspected. It validates the exact owner-confirmed role email assignments and checks only the exact MEMBER email in Auth before inviting; if an Auth account already exists, invitation is skipped to avoid duplicates.
- A shell heredoc terminator typo (NODEE) prevented the Node invitation step from executing. Fixed to NODE in commit 27dfb63cd8e032e537c8291ef2c12c7d2c3a70ea.
- Push to clean-rebuild-master-world-vip triggers the provisioning workflow. It will target only r01609066610@gmail.com if and only if exact-email lookup finds no existing Auth account. It does not use rakib12301111+member@gmail.com.
- This workflow can send an invitation; it cannot accept/confirm the email or set the invitee's password. ADMIN's existing invitation remains for the ADMIN account holder to accept. No passwords or invitation links are logged.
- Awaiting Actions run evidence. Do not mark invitation sent, email confirmed, password login, cross-role runtime tests, or login release PASS until logs and live Auth audit prove them. Login remains CLOSED.


## ২ ডিসেম্বর ২০২৬ — Live Auth readiness evidence (read-only)

- Provision workflow Run [46885079645](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885079645) completed SUCCESS. It checked only the exact mapped MEMBER email in auth.users; the MEMBER Auth account already exists, so it correctly skipped sending a duplicate invitation. It verified OWNER|OK, ADMIN|OK, MEMBER|OK and PERMISSION_CHECK|PASS. This is account/role existence, not email confirmation or password login.
- Read-only Auth audit Run [46885205076](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885205076) completed SUCCESS and returned: OWNER = EMAIL_CONFIRMED / PASSWORD_CREDENTIAL_EXISTS / SIGNIN_RECORDED / ROLE_OK; ADMIN = EMAIL_NOT_CONFIRMED / PASSWORD_NOT_SET / NO_SUCCESSFUL_SIGNIN_RECORDED / ROLE_OK; MEMBER = EMAIL_NOT_CONFIRMED / PASSWORD_NOT_SET / NO_SUCCESSFUL_SIGNIN_RECORDED / ROLE_OK.
- Therefore the MEMBER address mismatch seen in Gmail did not mean the exact mapped MEMBER Auth record was absent. The exact mapped MEMBER Auth user exists in the new Supabase project, but is unconfirmed and has no password credential. No invitation was resent because an Auth account already exists; no duplicate was created.
- Provision workflow was repaired: Node heredoc terminator corrected (commit 27dfb63...), and a read-only confirmation/password status audit step added. Its first run exposed an escaped shell line-continuation issue; corrected in commit d9f8df32f6dfed655e5b0dfa36074444bd95a6e1. Verification reruns are currently pending: Provision Run [46885423083](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423083), Auth Audit Run [46885423078](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423078).
- ADMIN and MEMBER email confirmation/password setup still require the respective account holders or a supported, verified Supabase Auth invitation flow. Do not mark those steps complete or reset/set passwords on their behalf. No passwords, OTPs, or invitation tokens were accessed or logged.
- Real password sign-in and cross-role runtime tests remain NOT PASS; Login Release remains CLOSED.


## ২ ডিসেম্বর ২০২৬ — Auth readiness rerun final result

- Corrected provisioning + read-only status workflow completed SUCCESS: [Run 46885423083](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423083). Exact role checks: OWNER|OK, ADMIN|OK, MEMBER|OK; PERMISSION_CHECK|PASS.
- Confirmation/password audit step completed SUCCESS within that run. Current live statuses remain: OWNER = EMAIL_CONFIRMED / PASSWORD_CREDENTIAL_EXISTS / SIGNIN_RECORDED; ADMIN = EMAIL_NOT_CONFIRMED / PASSWORD_NOT_SET / NO_SUCCESSFUL_SIGNIN_RECORDED; MEMBER = EMAIL_NOT_CONFIRMED / PASSWORD_NOT_SET / NO_SUCCESSFUL_SIGNIN_RECORDED. Separate read-only audit also completed SUCCESS: [Run 46885423078](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423078).
- MEMBER exact Auth record exists at the owner-mapped email and its MEMBER role row is correct. The +member alias Gmail invitation is not evidence of confirmation for the mapped address. Because the exact Auth account already exists, the safe provisioning workflow skipped creating/sending a duplicate invitation. Email confirmation/password are still outstanding.
- ADMIN likewise has an existing role row but no email confirmation or password credential. The Gmail invitation found for ADMIN is not proof it has been accepted.
- All code/workflow changes are verified; no email was confirmed, no password was set, and no login test was run. Login stays CLOSED. Cross-role tests and login release remain blocked until ADMIN and MEMBER independently complete confirmation/password setup.


## ২ ডিসেম্বর ২০২৬ — Provision Run #11 failure pinpoint এবং corrected status

- Run [46885265630](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885265630) সত্যিই FAILED হয়েছিল। Job log-এ শেষ error: `line 3: -v: command not found`, exit code 127। এটি password/auth failure নয়; read-only psql audit step-এর shell line-continuation formatting error।
- পরের commit `d9f8df32f6dfed655e5b0dfa36074444bd95a6e1`-এ shell continuation সংশোধন করা হয়। সংশোধিত Provision Run [46885423083](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423083) SUCCESS এবং পৃথক Auth Audit Run [46885423078](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423078) SUCCESS। তাই Run #11-কে বর্তমান অবস্থা হিসেবে গণ্য করা যাবে না; তবে ইতিহাস থেকে মুছেও ফেলা হবে না।
- Supabase-এর বর্তমান Auth documentation অনুযায়ী Admin `inviteUserByEmail` নতুন user-এর invitation flow; আগে থেকেই user থাকা email-এ invite পাঠানোর জন্য এটিকে নিরাপদ resend পদ্ধতি ধরে নেওয়া যাবে না। `auth.resend({type:'signup'})` কেবল existing signup confirmation resend করে; এটি invitation resend বলে নথিভুক্ত নয়। তাই existing unconfirmed invited ADMIN/MEMBER account-এর জন্য যাচাই ছাড়া signup resend বা duplicate invite চালানো হবে না।
- Official references: https://supabase.com/docs/guides/auth/users এবং https://supabase.com/docs/reference/javascript/auth-resend
- বর্তমান blocker অপরিবর্তিত: ADMIN ও MEMBER-এর `email_confirmed_at` নেই, `encrypted_password` ফাঁকা, successful sign-in নেই। তাদের নিজ নিজ mailbox/account holder-এর confirmation ও password setup আবশ্যক। OWNER-এর পূর্বের credential status অপরিবর্তিত।
- পরবর্তী ধাপ: Supabase Dashboard > Authentication > Users-এ exact mapped ADMIN ও MEMBER account-এর invitation status দেখে Supabase-supported invite acceptance/re-invitation action ব্যবহার করতে হবে; invite link/OTP/password কখনো chat বা logs-এ দেওয়া যাবে না। Account holder-ই link গ্রহণ ও password set করবেন। এরপর তিন role-এর password sign-in এবং positive/negative cross-role runtime tests চালাতে হবে।
- Login release **CLOSED** থাকবে। কোনো account confirmation, password reset/set, role write, production migration, wallet/referral mutation বা login release এই update-এ করা হয়নি।




## ২ ডিসেম্বর ২০২৬ — International Free Income মডিউল UI সংযোজন (OWNER / ADMIN / MEMBER)

### ব্যবহারকারীর নিশ্চিত scope
- MASTER WORLD VIP-এর একই অ্যাপের মধ্যে, আগের 24/7 Automatic Work থেকে সম্পূর্ণ আলাদা `International Free Income` মডিউল।
- OWNER, ADMIN ও MEMBER—তিনটি role-ই নিজ নিজ dashboard থেকে মডিউলে প্রবেশ করতে পারবেন; role অনুযায়ী কন্ট্রোল আলাদা থাকবে।
- Member-এর জন্য বিনামূল্যে যোগদান; কোনো বাধ্যতামূলক deposit, task, ad click বা ad view নয়।
- Member অ্যাপ ব্যবহার না করলেও যোগ্যতা/হিসাব চলতে পারে—তবে কেবল partner contract, platform capability, local law এবং consent policy তা সমর্থন করলে।
- কেবল বাস্তবে পাওয়া, যাচাইকৃত ও settled sponsor/partner revenue থেকে policy অনুযায়ী ভাগ বণ্টন হবে। আয় না থাকলে ব্যালেন্স শূন্য; USD ও স্থানীয় মুদ্রার হিসাব পৃথক; wallet credit ও payout evidence-backed ledger-এ হবে।
- স্পষ্ট ও প্রত্যাহারযোগ্য consent, bandwidth/data cap, stop control, privacy, multi-account/fake-traffic detection এবং duplicate payout protection আবশ্যক।
- OWNER global partner/policy/revenue-share control; ADMIN কেবল OWNER-বরাদ্দ operations/monitoring; MEMBER কেবল নিজের eligibility, income ও wallet তথ্য দেখবেন।

### এই update-এ repository-তে করা পরিবর্তন
- নতুন `app/international-income/index.html`: International Free Income-এর role-aware module UI; partner, income, wallet, consent, fraud/security এবং OWNER/ADMIN control sections।
- নতুন `app/international-income/index.js`: বিদ্যমান Supabase session ও deployed `role-gate` দিয়ে OWNER/ADMIN/MEMBER access যাচাই; অননুমোদিত বা অচেনা role হলে access বন্ধ।
- `app/owner/dashboard.html`, `app/admin/dashboard.html`, `app/member/dashboard.html`—তিনটি dashboard-এ নতুন module card ও link যোগ। আগের dashboard module বা code মুছে/প্রতিস্থাপন করা হয়নি।
- Branch: `clean-rebuild-master-world-vip`। Commits:
  - Module page: `e8b67d47c1c3675306797773779c903ead673ccb`
  - Role gate script: `1e3f3a36629cc0590c24849a695d7f61850f73d2`
  - Member dashboard: `e5ed67cdc628887e40839bdfd2f84ef0ac6beebd`
  - Admin dashboard: `f0e44af71f9344872bdab7c1ab4fb2194169b75a`
  - Owner dashboard: `fd8e1e367f54866521ce72111aeab56c9a2473c1`

### বর্তমান বাস্তব অবস্থা ও সীমাবদ্ধতা
- এটি UI/navigation ও role-gated access scaffold; **আসল আয়, partner SDK, bandwidth sharing, member income calculation, ledger posting বা payout backend তৈরি/চালু হয়নি**।
- Infatica বা অন্য কোনো partner-এর লিখিত approval, বাংলাদেশসহ দেশভিত্তিক availability, rate card, SDK terms বা payout contract এখনো যাচাইকৃত/অনুমোদিত নয়। কোনো partner connected বলা যাবে না।
- PWA background execution সীমাবদ্ধ; Android native SDK দরকার হতে পারে। Member-এর স্পষ্ট consent ছাড়া device/bandwidth resource ব্যবহার করা যাবে না।
- UI-তে স্পষ্টভাবে দেখানো হয়েছে যে partner অনুমোদিত/সংযুক্ত নয়, আয় ও payout চালু নয়, এবং balance শূন্য থাকবে।
- কোনো database migration, production write, wallet mutation, payout, referral mutation, secret পরিবর্তন বা production login release করা হয়নি।

### পরবর্তী নিরাপদ কাজ
1. তিনটি dashboard ও নতুন module-এর static/role-gate CI checks এবং GitHub Pages deploy ফলাফল যাচাই।
2. Infatica ও বিকল্প provider-এর কাছ থেকে লিখিত partner eligibility, Bangladesh/worldwide coverage, per-country payout terms, SDK/PWA/Android permissions, consent/privacy requirements এবং payment terms যাচাই।
3. Partner contract নিশ্চিত হওয়ার আগে bandwidth-sharing SDK বা income promise implement/activate নয়।
4. তারপর isolated test database-এ আলাদা International Income schema/ledger, fraud controls, consent records ও reconciliation tests তৈরি; production migration/payout-এর জন্য বিদ্যমান approval/safety gates বজায় থাকবে।
5. OWNER/ADMIN/MEMBER login runtime acceptance এখনও পৃথক blocker; login release CLOSED থাকবে যতক্ষণ না আগের handover-এ বর্ণিত সব positive/negative tests PASS হয়।


### International Free Income UI — CI verification result
- MEMBER dashboard source commit `e5ed67cdc628887e40839bdfd2f84ef0ac6beebd`: Auth Security Source Checks Run [46889206881](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46889206881) SUCCESS।
- International Income role-gate script commit `1e3f3a36629cc0590c24849a695d7f61850f73d2`: Auth Security Source Checks Run [46889166566](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46889166566) SUCCESS।
- New module page commit `e8b67d47c1c3675306797773779c903ead673ccb`: Auth Security Source Checks Run [46889156939](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46889156939) SUCCESS।
- ADMIN dashboard commit `f0e44af71f9344872bdab7c1ab4fb2194169b75a`: Auth Security Source Checks Run [46889213096](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46889213096) SUCCESS; both `source-security` and `disposable-postgres` jobs SUCCESS।
- OWNER dashboard commit `fd8e1e367f54866521ce72111aeab56c9a2473c1`: Auth Security Source Checks Run [46889225617](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46889225617) SUCCESS।
- এই checks হলো source/disposable-test evidence; production Pages deployment বা real income service activation নয়। Branch `clean-rebuild-master-world-vip`-এ কাজ রাখা হয়েছে; `main`-এ merge বা public deployment করা হয়নি। Login remains CLOSED as separately gated.

## ২০২৬-১২-০২ — MEMBER Invitation পুরোনো Project-এ Redirect হওয়া প্রতিরোধ

- Gmail-এ পাওয়া ২০২৬-১১-২৮ তারিখের `rakib12301111+member@gmail.com` invitation link-এর Supabase host ছিল legacy project `lztbbrzeuyjkuiyzrsxp`; এটি নতুন project-এর MEMBER invitation নয়।
- ২০২৬-১২-০১ তারিখের invitation নতুন project `arjgfuerunsxkonfkord` থেকে primary Gmail `rakib12301111@gmail.com`-এ এসেছে; এটি MEMBER alias mailbox-এ পাঠানো invitation-এর প্রমাণ নয়।
- Provisioning workflow commit `162f1f107dc29d95b6d44d2b575abc9f8bfe8934`: legacy Pages redirect hardcode সরানো হয়েছে। এখন `NEW_APP_AUTH_REDIRECT_URL` secret বাধ্যতামূলক; না থাকলে invite পাঠানোর আগেই workflow fail-closed হবে।
- Source regression test commit `c340952343c93223feac15071c320e1e1692afe7`; redirect/handover note commit `ddfa389ea6074449b5a577e1e3ba81c96938756b`।
- সঠিক নতুন অ্যাপের deployed HTTPS URL এখনো যাচাই করা হয়নি; তাই secret value অনুমান করে বসানো বা নতুন invitation পাঠানো হয়নি।
- MEMBER account/mapping, invitation acceptance, password setup এবং OWNER/ADMIN/MEMBER-এর positive ও cross-role negative login test pending। Auth release disabled থাকবে।
- পরবর্তী ধাপ: নতুন app-এর প্রকৃত deployed entry URL যাচাই করে GitHub repository secret `NEW_APP_AUTH_REDIRECT_URL` সেট করা; তারপর rate-limit/SMTP readiness যাচাই করে MEMBER-এর জন্য একবার invite workflow চালানো। পুরোনো invitation link ব্যবহার করা যাবে না।


## ২০২৬-১২-০২ — নতুন অ্যাপের Auth/Login readiness update

- Provision workflow Run #13: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46929946760 — job-level success; exact target/role input validation, MEMBER exact-email lookup, MEMBER role mapping step, OWNER/ADMIN/MEMBER role verification step, permission-boundary step এবং read-only password/sign-in readiness audit সব ধাপ চালানো হয়েছে। **তবে job-এর success একা MEMBER-এর final status বা বাস্তব Password Login সফল হওয়ার প্রমাণ নয়**; output/log-এর role-status ও password/sign-in ফল আলাদাভাবে নিশ্চিত করতে হবে।
- Auth Readiness Audit Run #5: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46929946690 — read-only audit workflow/job সফলভাবে শেষ; এটি login attempt নয়।
- Auth Security Source Checks Run #146: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46929971323 — FAIL; failure ছিল source assertion-এ redirect validation wording mismatch। এই failure-কে security pass হিসেবে ধরা যাবে না।
- সংশোধন: নতুন invitation redirect secret অনুপস্থিত হলে provisioning workflow এখন fail-closed হবে; redirect অবশ্যই absolute HTTPS app route হতে হবে এবং legacy GitHub Pages/local host প্রত্যাখ্যান করা হবে।
- সংশোধন: role-gate Edge Function আর legacy GitHub Pages origin hardcode করে না; এটি Supabase Function secret `APP_AUTH_ALLOWED_ORIGIN` থেকে exact origin নেবে এবং secret/origin না মিললে request প্রত্যাখ্যান করবে।
- সংশ্লিষ্ট commit: workflow `f39942cdb7aa3cf6bb3d9567ee471fdd97ffacf6`; source test `2e4d63e9daa82ecc92bd013638c722c02f79c4de` ও `c9bce7c846f3ae30dae98b90e1693d6a51f75b35`; role-gate `aefbc073acfe590f2afc810999753da04480a4bc`।
- **এখনো বাকি:** নতুন অ্যাপের সুনির্দিষ্ট HTTPS URL নিশ্চিত করা; GitHub Actions secret `NEW_APP_AUTH_REDIRECT_URL` এবং Supabase Function secret `APP_AUTH_ALLOWED_ORIGIN` একই নতুন অ্যাপ origin/route অনুযায়ী সেট করা; role-gate Function deploy করা; MEMBER invitation/confirmation/password setup প্রয়োজন হলে সম্পন্ন করা; OWNER/ADMIN/MEMBER-এর বাস্তব password login এবং cross-role deny tests চালানো।
- `app/shared/config.js`-এ anon key এখনো খালি এবং `authReleaseEnabled: false`; login ইচ্ছাকৃতভাবে বন্ধ। live positive/negative role tests PASS না হওয়া পর্যন্ত এই flag চালু করা যাবে না।
- এই কাজগুলো branch `clean-rebuild-master-world-vip`-এ; `main`/public Pages-এ deploy বা merge করা হয়নি। কোনো Production migration apply করা হয়নি।


### অতিরিক্ত ২০২৬-১২-০২ যাচাই
- Provision Run #14: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46930584761 — FAIL at “Validate exact target and role inputs”; PostgreSQL install, invitation, role write বা পরবর্তী ধাপ চালানো হয়নি। কারণ নতুন অ্যাপের `NEW_APP_AUTH_REDIRECT_URL` secret অনুপস্থিত/খালি; fail-closed guard কাজ করেছে।
- Role Gate Deploy Run #6: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46930617017 — Supabase নতুন project-এ `role-gate` function ACTIVE হিসেবে deploy/list-verify হয়েছে। তবে `APP_AUTH_ALLOWED_ORIGIN` secret সেট না থাকলে function কোনো browser origin-কে অনুমতি দেবে না; এটি ইচ্ছাকৃত fail-closed আচরণ।
- Auth Security Source Checks Run #147 PASS: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46930596675 — ওই commit-এর source checks সফল। পরের CORS পরিবর্তনের পর Run #148/#149 FAIL ছিল stale test assertion-এর কারণে; assertion সংশোধনের commit `a30d5c2e9af174a4209e9c48b7796c746879f11b`-এ নতুন Run #150 শুরু হয়েছে এবং ফলাফলের অপেক্ষা।
- কোনো invitation পাঠানো হয়নি Run #14-এ; কোনো password reset বা login test করা হয়নি। Login flag বন্ধই আছে।


## ২০২৬-১২-০২ — নতুন অ্যাপের HTTPS Hosting Blocker (সর্বশেষ অবস্থা)

- বর্তমান যাচাইয়ে নতুন MASTER WORLD VIP অ্যাপের আলাদা, চালু HTTPS ওয়েবসাইট/entry URL পাওয়া যায়নি। পুরোনো GitHub Pages URL `https://rakib12301111-droid.github.io/master-world-vip/` নতুন অ্যাপের URL হিসেবে ব্যবহার করা যাবে না।
- নতুন Supabase project: `arjgfuerunsxkonfkord`; `app/shared/config.js`-এ public anon key এখনো খালি এবং `authReleaseEnabled: false`। Login বন্ধ রাখা হয়েছে।
- Provision Run #14: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46930584761 — `NEW_APP_AUTH_REDIRECT_URL` খালি থাকায় validation-এ fail-closed; invitation পাঠানো হয়নি।
- Role Gate Deploy Run #6: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46930617017 — Function deploy হয়েছে; `APP_AUTH_ALLOWED_ORIGIN` secret সঠিকভাবে সেট না হওয়া পর্যন্ত browser request allow হবে না।
- Auth Security Source Checks Run #150: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46930806089 — source checks SUCCESS; এটি বাস্তব password login বা deployed app verification নয়।
- পরবর্তী বাধ্যতামূলক কাজ: নতুন app-এর hosting/HTTPS URL তৈরি ও যাচাই; তারপর GitHub secret `NEW_APP_AUTH_REDIRECT_URL`-এ সঠিক app route এবং Supabase Function secret `APP_AUTH_ALLOWED_ORIGIN`-এ একই site origin সেট করা; এরপর invitation/role-gate পরীক্ষা; তারপর OWNER, ADMIN, MEMBER-এর positive password login ও cross-role negative permission পরীক্ষা।
- এই URL না পাওয়া পর্যন্ত secret অনুমান করে বসানো, invitation পাঠানো, login release flag চালু করা, `main` merge বা public deployment করা যাবে না। Production migration-ও apply করা হয়নি।


## ২০২৬-১২-০২ — নতুন অ্যাপের HTTPS ঠিকানা খোঁজার Hosting Audit

এই ধাপে সংযুক্ত Vercel account এবং GitHub branch read-only ভাবে পরীক্ষা করা হয়েছে:

- Vercel team পাওয়া গেছে: Hobby plan; এই GitHub repository `rakib12301111-droid/master-world-vip`-এর সঙ্গে কোনো Vercel Git project linked নেই।
- Vercel project-name search-এ শুধু `master-world-vip-backend` project পাওয়া গেছে; repository filter-এ frontend app project পাওয়া যায়নি।
- `master-world-vip-backend`-এর সাম্প্রতিক deployment তালিকা শূন্য; তাই এই project থেকে কোনো deployed frontend URL প্রমাণিত হয়নি।
- Vercel preview lookup-এ `clean-rebuild-master-world-vip` branch-এর জন্য ফল: repository/commit কোনো Vercel project-এর সঙ্গে linked নয়; preview URL নেই।
- সিদ্ধান্ত: এই audit-এর মাধ্যমে নতুন MASTER WORLD VIP frontend-এর কোনো live HTTPS URL পাওয়া যায়নি। `master-world-vip-backend` নামের project-কে frontend URL ধরে নেওয়া যাবে না।
- নিরাপত্তা/রিলিজ সীমা: Vercel Git project creation/deployment করা হয়নি, কারণ tool-এর Git-project flow production branch থেকে deployment করতে পারে এবং বর্তমান production branch-এ legacy app থাকতে পারে। `main`, Pages এবং production deployment অপরিবর্তিত।
- পরবর্তী নিরাপদ পথ: নতুন app source-কে আলাদা Vercel project-এ নির্দিষ্ট clean branch `clean-rebuild-master-world-vip` থেকে deploy করার explicit branch-targeted setup প্রয়োজন। Project/preview URL হাতে এলে সেটি যাচাই করে GitHub `NEW_APP_AUTH_REDIRECT_URL` ও Supabase Function `APP_AUTH_ALLOWED_ORIGIN` configure করতে হবে। এরপর invitation এবং OWNER/ADMIN/MEMBER বাস্তব login/role tests চালানো যাবে।
- এখনো `NEW_APP_AUTH_REDIRECT_URL` এবং `APP_AUTH_ALLOWED_ORIGIN` অনুমান করে সেট করা হয়নি; invitation পাঠানো হয়নি; login release বন্ধ; production migration apply হয়নি।


## ২০২৬-১২-০২ — নতুন MASTER WORLD VIP Vercel Project Deploy সম্পন্ন

আগের hosting audit-এর পর ব্যবহারকারীর নির্দেশ অনুযায়ী নতুন অ্যাপকে অগ্রাধিকার দিয়ে আলাদা Vercel project তৈরি ও deploy করা হয়েছে।

- Vercel Project: `master-world-vip-new`
- Project ID: `prj_BgT1BRMcw5XEbgd0Cy5LrB1Fn3Uv`
- Team plan: Hobby
- Source repository: `rakib12301111-droid/master-world-vip`
- নির্দিষ্ট source branch: `clean-rebuild-master-world-vip`
- প্রথম deploy: `dpl_BQwzFMhVNpGcrpXAh1rvTtso7Dkx` — READY; পরবর্তী metadata fix deploy দ্বারা superseded।
- সর্বশেষ deploy: `dpl_3YF4PTNmWuKNxKXzBT1EMeMdZsLA` — READY, target production, branch `clean-rebuild-master-world-vip`, commit `c1850d13f17da1da15447ad40b5e73a6ad063be6`।
- Stable HTTPS URL: https://master-world-vip-new.vercel.app
- Deployment URL: https://master-world-vip-6xy0mv3h5-mohammad-rakib-islam.vercel.app
- Vercel project domain listing-এ `master-world-vip-new.vercel.app` verified=true এবং latest deployment alias-এ উপস্থিত।
- Project SSO protection বন্ধ করা হয়েছে, যাতে public app URL-এ Vercel team login বাধ্যতামূলক না হয়; password protection ও trusted IP restriction বন্ধ।
- নতুন app-এর root `index.html`-এর Open Graph URL পুরোনো GitHub Pages address থেকে নতুন stable Vercel URL-এ সংশোধন করা হয়েছে। এই পরিবর্তন clean branch-এ commit `c1850d13f17da1da15447ad40b5e73a6ad063be6`।
- পুরোনো `main` branch ও GitHub Pages-এ কোনো পরিবর্তন করা হয়নি। Vercel project আলাদা; source deploy সরাসরি clean branch-এর নির্দিষ্ট commit থেকে করা হয়েছে।
- গুরুত্বপূর্ণ: এটি hosting deployment READY প্রমাণ করে; বাস্তব OWNER/ADMIN/MEMBER password login বা role isolation এখনো PASS প্রমাণ করে না। Login release বন্ধই থাকবে।
- পরবর্তী কাজ: নতুন stable origin `https://master-world-vip-new.vercel.app` এবং সঠিক auth callback route যাচাই করে GitHub secret `NEW_APP_AUTH_REDIRECT_URL` সেট করা; Supabase Function secret `APP_AUTH_ALLOWED_ORIGIN`-এ শুধু origin `https://master-world-vip-new.vercel.app` সেট করা; তারপর auth provisioning/invitation এবং বাস্তব positive/negative role login tests করা। Callback route অনুমান করে সেট করা যাবে না।


## ২০২৬-১২-০২ — নতুন অ্যাপের OWNER/ADMIN/MEMBER Login বাস্তব পরীক্ষার বর্তমান অবস্থা

### নতুন অ্যাপের নির্দিষ্ট লক্ষ্য
- Frontend origin: https://master-world-vip-new.vercel.app
- নতুন Supabase project ref: `arjgfuerunsxkonfkord`
- Source branch: `clean-rebuild-master-world-vip`
- Login routes: `/app/owner/index.html`, `/app/admin/index.html`, `/app/member/index.html`
- Password recovery route: `/app/auth/password-recovery.html`; password update route: `/app/auth/password-update.html`

### সর্বশেষ বাস্তব database/Auth readiness evidence
- Read-only Auth Readiness Audit Run #6: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423078 — job SUCCESS, কিন্তু ফল:
  - OWNER: EMAIL_CONFIRMED, PASSWORD_CREDENTIAL_EXISTS, SIGNIN_RECORDED, ROLE_OK
  - ADMIN: EMAIL_NOT_CONFIRMED, PASSWORD_NOT_SET, NO_SUCCESSFUL_SIGNIN_RECORDED, ROLE_OK
  - MEMBER: EMAIL_NOT_CONFIRMED, PASSWORD_NOT_SET, NO_SUCCESSFUL_SIGNIN_RECORDED, ROLE_OK
- Provision/role mapping Run #7: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46885423083 — OWNER|OK, ADMIN|OK, MEMBER|OK, PERMISSION_CHECK|PASS. এই PASS কেবল role mapping এবং database privilege boundary; এটি password login বা API authorization test নয়।
- Role Gate deployment Run #6: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46883745098 — deployment listing verification SUCCESS; live user login/role authorization test নয়।
- তাই ADMIN ও MEMBER এখনও নিজের invitation/email confirmation সম্পন্ন করে password সেট করেনি; তাদের login পরীক্ষা এখনো চালানো সম্ভব নয়। কোনো ব্যক্তির password/OTP চাওয়া বা সংরক্ষণ করা যাবে না।

### Source/config blockers confirmed
- `app/shared/config.js`-এ Supabase URL ঠিক আছে, কিন্তু browser-safe anon/publishable key এখনও empty এবং `authReleaseEnabled: false`; এই অবস্থায় frontend login submit disabled থাকবে।
- Supabase connector-এর project read/key/function/table/migration calls সবই target project-এর জন্য `MCP error -32600: You do not have permission to perform this action` দিয়েছে। কোনো Supabase live setting এই connector দিয়ে পরিবর্তন হয়নি।
- Role Gate source `APP_AUTH_ALLOWED_ORIGIN` env secret না থাকলে origin validation বন্ধ রাখে; secret configured হয়েছে—এমন live evidence এখনও নেই।
- GitHub workflow run #14-এ আগের redirect secret missing ছিল; পরবর্তী provisioning run #7-এর validation step সফল হয়েছে, তবে secret value log-এ প্রকাশ করা হয়নি। Exact configured value এই log থেকে যাচাই করা যায়নি।

### নতুন Auth setup automation source (এখনও চালানো হয়নি)
- Commit `c0ac22e98bf22d5ec85f18872155cc86dca07d0c`: `.github/workflows/configure-new-app-auth.yml` যোগ হয়েছে; এটি Management API token দিয়ে publishable key, Auth URL config, allowed origin, এবং frontend config সেট করার জন্য লেখা। এই নতুন workflow commit-এর জন্য কোনো run evidence পাওয়া যায়নি; তাই এটি execute হয়েছে বলা যাবে না।
- Commit `e336b62a7bf353d070ddb748b58810f060471ddc`: বিদ্যমান `.github/workflows/deploy-role-gate.yml`-এ আলাদা `configure-new-app-auth` job যোগ হয়েছে। এই commit-এর workflow run এখনো পাওয়া যায়নি; তাই Auth URL/secret/key update সফল হয়েছে বলা যাবে না।
- এই দুই source commit-এ `authReleaseEnabled` false-ই রাখার নির্দেশ আছে। Frontend config-এ কেবল browser-safe `sb_publishable_` key ঢুকবে; কোনো secret/service-role/database credential browser-এ যাবে না।
- Supabase Management API endpoint ও current auth redirect guidance অনুযায়ী site URL হবে নতুন Vercel origin, redirect allow-list-এ exact OWNER/ADMIN/MEMBER login ও password-update routes; public self-signup বন্ধ রাখার জন্য `disable_signup=true`। Reference: Supabase Auth redirect docs https://supabase.com/docs/guides/auth/redirect-urls এবং Management API auth config https://supabase.com/docs/reference/api/v1-update-auth-service-config।

### Login acceptance status / release gate
- OWNER positive password login: database-এ prior sign-in recorded, কিন্তু নতুন Vercel app + বর্তমান Role Gate end-to-end acceptance এখনও NOT RUN।
- ADMIN positive login: BLOCKED — email unconfirmed/password not set।
- MEMBER positive login: BLOCKED — email unconfirmed/password not set।
- ADMIN/MEMBER cross-role denial, MEMBER-to-MEMBER isolation, forged-role/self-escalation, protected RPC/API/RLS, recovery-token expiry/reuse, sign-out/session revocation: NOT RUN।
- Login release flag MUST remain false. Do not enable login merely because GitHub workflow or deployment shows SUCCESS.
- No Production migration, role reassignment, wallet mutation, or referral payout performed.

### পরবর্তী একমাত্র কার্যকর ধাপ
1. GitHub Actions-এ বিদ্যমান `Deploy MASTER WORLD VIP Role Gate` workflow-টি `clean-rebuild-master-world-vip` branch নির্বাচন করে manual `Run workflow` করতে হবে, যাতে `configure-new-app-auth` job Management API permission আছে কি না যাচাই করে এবং কাজগুলো বাস্তবে সম্পন্ন করে। Run evidence ছাড়া এই job সফল বলে ধরা যাবে না।
2. সফল হলে resulting `app/shared/config.js` commit থেকে নতুন Vercel Project-এ redeploy করে public key/origin setup live যাচাই করতে হবে।
3. ADMIN ও MEMBER নিজ নিজ নতুন Supabase invitation/confirmation email খুলে নিজেরাই email confirm ও password set করবে। Password কখনো chat-এ পাঠাবে না।
4. তারপর OWNER/ADMIN/MEMBER positive sign-in এবং cross-role negative tests protected runner-এ চালাতে হবে। সব required test PASS হলেই আলাদা explicit release decision নিয়ে Login enable করা যাবে।

### এই আপডেটের সীমা
- নতুন project/branch-এ Auth automation source ও handover update হয়েছে।
- কোনো Supabase Auth URL config, Edge Function secret, public key, user password, or Production migration live পরিবর্তন সফল হয়েছে—এমন প্রমাণ এখনো নেই।


## ২ ডিসেম্বর ২০২৬ — OWNER / ADMIN Login ও Owner-only Permission পুনঃযাচাই

### বর্তমান যাচাইকৃত অবস্থা
- Role Gate deploy run 46883745098-এর deploy-role-gate job সফল (success)। এটি Edge Function deployment/job success; বাস্তব OWNER/ADMIN password login test নয়।
- Auth Readiness Audit run 46885423078 সফল হলেও audit result: OWNER-এর password credential ও sign-in record আছে; ADMIN-এর email confirmation ও password credential নেই এবং successful sign-in record নেই।
- Provision/role mapping run 46885423083: OWNER/ADMIN/MEMBER role mapping OK, permission mapping check PASS। এটি role mapping check; end-to-end Owner-only API denial test নয়।
- Branch clean-rebuild-master-world-vip-এর app/shared/config.js-এ public anon/publishable key এখনো খালি এবং authReleaseEnabled: false। তাই Login Release বন্ধই থাকবে।
- .github/workflows/deploy-role-gate.yml-এ configure-new-app-auth job যোগ করা আছে, কিন্তু এই যাচাইয়ের সময় তার কোনো নতুন run/job result পাওয়া যায়নি। ফলে Supabase Auth URL, public publishable key, এবং APP_AUTH_ALLOWED_ORIGIN live update হয়েছে—এমন প্রমাণ নেই।

### OWNER / ADMIN acceptance criteria — সবগুলো PASS না হওয়া পর্যন্ত Login Release নিষিদ্ধ
1. OWNER নিজের confirmed account দিয়ে নতুন app-এ password login করতে পারবে এবং server-side verified role OWNER পাবে।
2. ADMIN নিজের confirmed account দিয়ে password login করতে পারবে এবং server-side verified role ADMIN পাবে।
3. ADMIN দিয়ে Owner-only endpoint/RPC/table mutation (যেমন owner settings, ownership/role assignment, privileged account control) চালালে server/database 403/permission denied দেবে; UI-তে button লুকানো একা যথেষ্ট নয়।
4. ADMIN নিজের ADMIN-অনুমোদিত কাজ করতে পারবে; OWNER-only action করতে পারবে না।
5. OWNER ও ADMIN-এর session/logout/recovery flow সঠিক account-এ সীমাবদ্ধ থাকবে; cross-role session leakage হবে না।
6. প্রতিটি test-এ বাস্তব request/response বা automated test log evidence সংরক্ষণ করতে হবে; role mapping PASS-কে login বা authorization acceptance হিসেবে গণ্য করা যাবে না।

### পরবর্তী পদক্ষেপ
- GitHub Actions → Deploy MASTER WORLD VIP Role Gate workflow-তে branch clean-rebuild-master-world-vip নির্বাচন করে Run workflow চালাতে হবে। এটি configure-new-app-auth job-সহ workflow; নতুন run না হওয়া পর্যন্ত Auth config setup unverified।
- ওই job সফল হলে exact commit-এ নতুন app deploy ও public page smoke test করতে হবে।
- ADMIN-এর invitation/confirmation সম্পন্ন করে ADMIN নিজে password সেট করবেন; password কখনো চ্যাটে পাঠাবেন না। OWNER credential-ও চ্যাটে দেওয়া যাবে না।
- এরপর real login এবং OWNER-only positive/negative authorization tests চালাতে হবে। সব PASS না হওয়া পর্যন্ত authReleaseEnabled: false অপরিবর্তিত থাকবে।

**অর্থনৈতিক সীমা:** TinyFish wallet top-up বা $10/$25/$50 payment এই GitHub Actions workflow চালানোর পূর্বশর্ত নয়; ব্যবহারকারীর কাছ থেকে কোনো payment প্রয়োজন নেই।


## ২ ডিসেম্বর ২০২৬ — Workflow পুনরায় চালানোর চেষ্টা
- `.github/workflows/deploy-role-gate.yml`-এ push-trigger মন্তব্যসহ একটি workflow-file commit করা হয়েছে: `19639f001f6ddffe421f0d15c093767f1ca3b648`। উদ্দেশ্য ছিল clean branch-এ workflow পুনরায় চালু করা।
- এই commit-এর জন্য GitHub Actions push event run খুঁজে পাওয়া যায়নি; তাই `configure-new-app-auth` job শুরু হয়েছে বা সফল হয়েছে বলা যাচ্ছে না।
- Browser automation দিয়ে Run workflow চাপার চেষ্টাও শুরু হয়নি; automation service wallet balance `-$0.208` হওয়ায় run শুরু করতে অস্বীকার করেছে। ব্যবহারকারীকে কোনো top-up দিতে বলা হচ্ছে না।
- পরবর্তী নির্ভরযোগ্য ধাপ: GitHub Actions UI-তে Deploy MASTER WORLD VIP Role Gate workflow-তে clean-rebuild-master-world-vip branch নির্বাচন করে Run workflow চাপা; তারপর run ID/job logs যাচাই।


## ২ ডিসেম্বর ২০২৬ — Supabase Management API 401 বিশ্লেষণ ও PAT fallback সংশোধন

- ব্যবহারকারীর দেওয়া Run #7-এর log-এ GET /v1/projects/$PROJECT_REF/api-keys?reveal=true request HTTP 401 দিয়ে ব্যর্থ হয়েছে। এটি API-তে পাঠানো Management API token গ্রহণ করা হয়নি—এমন প্রমাণ; Publishable Key উদ্ধার হয়নি, Auth URL/redirect config বা Edge Function secret update ধাপেও পৌঁছায়নি।
- .github/workflows/deploy-role-gate.yml-এর publishable-key step সংশোধন করে এখন NEW_SUPABASE_ACCESS_TOKEN ব্যর্থ হলে SUPABASE_ACCESS_TOKEN দিয়ে দ্বিতীয়বার চেষ্টা করবে। উভয় token-ই 401 হলে পরিষ্কার error দেবে; 403 হলে অনুমতি/Project scope সমস্যা আলাদা করে জানাবে। Token ও key mask করা থাকবে।
- সংশোধনের commit: 9345bd25cd18d21a061cb942877e5f04e7e118fd। Branch clean-rebuild-master-world-vip-এ ফাইল পুনরায় পড়ে নিশ্চিত করা হয়েছে যে fallback code commit হয়েছে।
- এই commit SHA-এর জন্য GitHub Actions push run lookup-এ কোনো run পাওয়া যায়নি। তাই সংশোধিত step execute হয়েছে বা Auth setup সফল হয়েছে—এমন দাবি করা যাবে না।
- পরবর্তী ধাপ: GitHub Actions UI-তে Deploy MASTER WORLD VIP Role Gate workflow খুলে clean-rebuild-master-world-vip branch-এ Run workflow চাপতে হবে। তারপর নতুন run ID ও configure-new-app-auth job logs পরীক্ষা করতে হবে।
- যদি উভয় token 401 দেয়, GitHub Secrets-এ token-এর validity/expiry এবং সঠিক Supabase project access যাচাই করতে হবে। যদি 403 দেয়, API Keys read ও API Key Secrets read এবং project scope অনুমতি যাচাই করতে হবে। Token value কখনো chat/log-এ প্রকাশ করা যাবে না।
- Login Release এখনো false থাকবে। OWNER/ADMIN real password login ও ADMIN-এর Owner-only action denial tests সব PASS না হওয়া পর্যন্ত Login enable করা যাবে না।
- TinyFish wallet top-up বা ব্যবহারকারীর ব্যক্তিগত payment প্রয়োজন নেই।


## 2026-12-02 — Avoid duplicate Role Gate deployment; Auth Management API permission blocker

- Verified Role Gate was already deployed and independently listed as ACTIVE with verify_jwt=true in successful run #8 (run ID 46932747473, deploy-role-gate job SUCCESS; listing step SUCCESS). This does not prove interactive password login.
- Updated .github/workflows/deploy-role-gate.yml in commit 4544d242ad38750840d2e9660cd81b90e8d6b140 so ordinary push-triggered Auth configuration runs skip the already-verified Role Gate redeployment. Intentional manual workflow_dispatch still retains the deploy job.
- New run #10 (46934918483): Auth setup attempted both configured PATs. NEW_SUPABASE_ACCESS_TOKEN returned HTTP 401; SUPABASE_ACCESS_TOKEN returned HTTP 403 indicating the token is recognized but lacks API Keys read/API Key Secrets read permission or project scope. Auth URLs, APP_AUTH_ALLOWED_ORIGIN, and browser publishable key were not changed; later steps skipped. Role Gate deploy job was correctly SKIPPED by the new guard.
- Older queued run #9 (46933627128) is now redundant. It was created before the duplicate-deploy guard and may redeploy the already-verified Role Gate; canceling that queued run is safe because a newer run already tested the improved Auth token fallback. Do not cancel or rerun successful Auth/RLS, source security, Role Mapping, or prior Role Gate verification jobs.
- Next blocker is Supabase Management API token access: use a valid token with the target project scope and permissions to read API keys and API key secrets. Never paste the token into chat. Login remains disabled; no production migration or wallet action performed.


## ২ ডিসেম্বর ২০২৬ — Workflow cleanup status (latest check)

- GitHub Actions-এর সর্বশেষ runs তালিকায় Run #9 (46933627128) এখনো `queued`; Run #10 (46934918483) `completed` / `failure`। Run #10-এর Auth configuration ব্যর্থতার কারণ আগের log-এ নিশ্চিত HTTP 401 + HTTP 403 PAT permission/scope blocker; Role Gate redeploy job `skipped`।
- এই সংযুক্ত GitHub ব্যবস্থায় workflow run cancel/delete করার write action উপলব্ধ নয়; তাই Run #9 আমি নিজে cancel করতে পারিনি। ব্যবহারকারী GitHub Actions-এ Run #9 খুলে `Cancel workflow` চাপবেন। Run #10 cancel করার প্রয়োজন নেই—এটি ইতিমধ্যে শেষ।
- পুরোনো workflow run history/log মুছে ফেলা হবে না: এগুলো নিরাপত্তা ও deployment audit evidence। সফল Role Gate deployment, Auth/RLS/source security, role mapping tests, এবং `PROJECT_HANDOVER_MASTER_BN.md`-ও প্রয়োজনীয় রেকর্ড—মুছবেন না।
- এই মুহূর্তে নিশ্চিতভাবে অপ্রয়োজনীয় কোনো source file শনাক্ত হয়নি; অনুমান করে workflow, migration, secrets, বা project files delete করা হয়নি।
- পরবর্তী কাজ: Supabase Management API token-এ target project scope এবং API Keys read + API Key Secrets read permission ঠিক করা; তারপর কেবল Auth configuration পুনরায় যাচাই। Login Release `false` থাকবে যতক্ষণ OWNER/ADMIN real password login এবং OWNER-only positive/negative authorization tests PASS না হয়।


## ২ ডিসেম্বর ২০২৬ — Auth token blocker-এর নিরাপদ workflow প্রস্তুতি

- Supabase-এর বর্তমান PAT নথি অনুযায়ী scoped PAT-এর permission token তৈরির সময় নির্ধারিত হয়; বিদ্যমান scoped token-এর permission পরে edit করা যায় না—প্রয়োজনে নতুন token তৈরি করে GitHub Secret replace করতে হবে।
- .github/workflows/deploy-role-gate.yml আপডেট: workflow এখন শুধু workflow_dispatch-এ চলবে; file push হলেই আর ব্যর্থ Auth run তৈরি হবে না। আগেই ACTIVE/verify_jwt=true হিসেবে যাচাইকৃত Role Gate-কে এই Auth setup workflow থেকে আর redeploy করা হবে না।
- 403 error message-এ এখন প্রয়োজনীয় scope স্পষ্ট দেখাবে: target project scope; API Keys Read; API Key Secrets Read; Auth config Read and write; Project settings Read and write; Edge function secrets Read and write। GitHub Contents write permission GITHUB_TOKEN দিয়ে আলাদা ভাবে ব্যবহৃত হয়।
- Workflow update commit: b818715fc7c155a198100aaf5c606f1c8424349e। এই commit নিজে কোনো workflow run শুরু করে না।
- পরবর্তী নির্ভরতা: Supabase account owner-কে Supabase Dashboard → Account → Access Tokens-এ target project arjgfuerunsxkonfkord scope করে উপরের সীমিত permission-সহ নতুন PAT তৈরি করতে হবে; এরপর GitHub repo Settings → Secrets and variables → Actions-এ NEW_SUPABASE_ACCESS_TOKEN secret-এর value replace করতে হবে। Token value chat-এ দেওয়া যাবে না।
- Secret replace হওয়ার পরই GitHub Actions-এ Deploy MASTER WORLD VIP Role Gate workflow-র Run workflow দিয়ে Auth configuration চালাতে হবে। সফল run-এ Auth URL, signup disable, Edge Function origin secret, publishable key config update যাচাই হবে। authReleaseEnabled: false থাকবে।
- OWNER/ADMIN real password login ও server-side Owner-only positive/negative authorization tests এখনো অসম্পন্ন; Login Release বন্ধ। কোনো user payment/top-up প্রয়োজন নেই।


## ৩ ডিসেম্বর ২০২৬ — Auth workflow token selection hardening

- ব্যবহারকারীর দেওয়া পুরোনো GitHub Actions log-এ curl --fail দিয়ে api-keys?reveal=true request HTTP 401-এ থেমেছে; তাই ওই run-এ publishable key উদ্ধার হয়নি এবং পরবর্তী Auth config/Edge Function secret/frontend config ধাপ চলেনি।
- Log-এর shell/env shape (curl --fail এবং pre-populated SUPABASE_MGMT_TOKEN) বর্তমান workflow source-এর token-selection step-এর সঙ্গে মেলে না; এটি আগের workflow revision/run-এর evidence। নতুন secret update-এর পরের run-এর ফল হিসেবে এই log গণ্য করা যাবে না।
- .github/workflows/deploy-role-gate.yml-এ token selection আরও কঠোর করা হয়েছে: এখন কেবল NEW_SUPABASE_ACCESS_TOKEN ব্যবহার হবে; পুরোনো SUPABASE_ACCESS_TOKEN fallback সম্পূর্ণ বাদ। Secret অনুপস্থিত হলে স্পষ্ট error; HTTP 401 হলে secret-এ সঠিক নতুন Supabase PAT আছে কি না/মেয়াদ আছে কি না যাচাইয়ের নির্দেশ; HTTP 403 হলে project scope/API Keys permission blocker আলাদা করে দেখাবে। Token ও publishable key mask করা থাকবে।
- Workflow update commit: 7715a58fa5a15a40433672b1cfd9ea12a37cd1fc (branch: clean-rebuild-master-world-vip).
- এই source update নিজে workflow run শুরু করেনি; Supabase API-তে token সফলভাবে গ্রহণ হয়েছে—এমন প্রমাণ নেই। পরবর্তী যাচাইয়ের জন্য GitHub Actions UI-তে Deploy MASTER WORLD VIP Role Gate workflow manual Run করতে হবে; run log-এ নতুন step title হবে “Read browser-safe publishable key using the new scoped PAT only”।
- Login Release false থাকবে। কোনো Production migration, live login enable, wallet/payment বা top-up করা হয়নি।

- অতিরিক্ত cleanup commit: ae7cecbdde0d2acd22bc270929161741aefbfbbd — workflow job environment থেকেও পুরোনো SUPABASE_ACCESS_TOKEN mapping সরানো হয়েছে; পুনরায় fetch করে নিশ্চিত করা হয়েছে যে legacy secret mapping নেই এবং new-token-only step আছে।

## ৩ ডিসেম্বর ২০২৬ — GitHub Actions ব্যর্থ Run ও পুনরাবৃত্তি Audit

### Branch / Auth workflow source
- Branch head যাচাই: `231a52758a583bbaf131c1de050eb7c9e7267cf6`।
- Auth workflow source commit: `ae7cecbdde0d2acd22bc270929161741aefbfbbd`। পুনরায় fetch করে দেখা হয়েছে: step “Read browser-safe publishable key using the new scoped PAT only” আছে; job env-এ legacy `secrets.SUPABASE_ACCESS_TOKEN` mapping নেই।
- Workflow update commit `7715a58fa5a15a40433672b1cfd9ea12a37cd1fc`-এ new PAT-only token selection করা হয়েছিল; পরের cleanup commit `ae7cecbdde0d2acd22bc270929161741aefbfbbd`-এ পুরোনো token env mapping সরানো হয়েছে।
- এই workflow file এখন manual `workflow_dispatch` only; source commit/push নিজে Auth workflow run তৈরি করে না।

### সর্বশেষ দৃশ্যমান Auth workflow Run evidence
- GitHub Actions API-তে এই audit-এ দৃশ্যমান সর্বশেষ run ছিল #10, ID `46934918483`, commit `4544d242ad38750840d2e9660cd81b90e8d6b140`, conclusion failure।
- Job `configure-new-app-auth`-এর failed step ছিল পুরোনো title “Read browser-safe publishable key with configured PAT fallback”; log-এ NEW token HTTP 401, পুরোনো SUPABASE token HTTP 403। Auth URL, Edge Function origin secret ও frontend config ধাপ skipped।
- গুরুত্বপূর্ণ: Run #10-এর commit নতুন PAT-only workflow fix commit-এর আগের। এটি নতুন fix-এর post-change test নয়।
- এই audit-এ নতুন source commits `7715a58...`, `ae7cec...`, `231a527...`-এর সঙ্গে যুক্ত কোনো push run পাওয়া যায়নি। বর্তমান branch head-এর পরবর্তী manual dispatch run-ও API run list-এ দৃশ্যমান হয়নি। তাই ব্যবহারকারীর সাম্প্রতিক “আবার ফেল” দাবির নির্দিষ্ট Run ID/log এখনো মেলানো যায়নি; নতুন run-এর failure mode নিশ্চিত বলা যাবে না।
- পুরোনো Run #9 ID `46933627128` API তালিকায় এখনো `queued`; এই সংযোগে cancel action নেই, তাই cancel করা হয়েছে বলা যাবে না। এটি নতুন করে retry করা যাবে না।

### একই কাজ পুনরাবৃত্তি ও অন্যান্য Run audit
- Role Gate deploy Run #5 ID `46883745098` আগে success ছিল; পরবর্তী Auth runs #7/#8/#10-এ deploy job success/skipped বা Auth job failure ছিল। Role Gate পুনরায় deploy করার দরকার নেই, যতক্ষণ না function source/config বদলায়।
- Auth Security Source Checks: #146/#148/#149 failure দেখা গেছে, কিন্তু পরবর্তী #150 ID `46930806089` success — এই source-check failure-গুলো পরবর্তী successful run দ্বারা superseded।
- DB Safety Pipeline: #126 ID `46876119555` failure; পরবর্তী #127 ID `46876785611` success — backup/restore workflow-এর পুরোনো failure পরবর্তী successful run দ্বারা superseded। Production migration apply হয়েছে—এমন অর্থ নয়।
- Disposable migration validation: #172–#175-এর কিছু failure ছিল; পরবর্তী #177 ID `46876119620` success। আলাদা migration safety verification #672 ID `46876119566` success; #673 failure একটি পরবর্তী referral branch commit-এ।
- Referral reward processor: #21/#22/#23 failure; #23-এর log-এ `public.process_eligible_referrals()` function নেই। এটি referral processor-এর পৃথক blocker; Auth PAT issue নয় এবং এই audit-এ পরবর্তী successful processor run পাওয়া যায়নি।
- OWNER/ADMIN/MEMBER provisioning: #14 ID `46930584761` failure; log-এ `NEW_APP_AUTH_REDIRECT_URL` missing বলে invitation step নিরাপদে বন্ধ হয়েছে। এটি আলাদা provisioning config blocker; নতুন Auth PAT workflow-এর সঙ্গে এক নয়।
- Run #7/#8/#10 Auth configuration failure; এগুলো একই Supabase Management API key-retrieval stage-এ ব্যর্থ হলেও আলাদা commit/run; সফলতা হিসেবে গণ্য করা যাবে না।

### পরবর্তী নিরাপদ পদক্ষেপ
1. Auth workflow-এ আরেকটি নতুন code change বা একই run পুনরায় চালানো হবে না, যতক্ষণ না post-fix manual run ID/log শনাক্ত করা যায়।
2. GitHub Actions-এর Deploy MASTER WORLD VIP Role Gate page-এ latest manual run-এর URL/ID নিয়ে log যাচাই করতে হবে। যদি run নতুন source step title ব্যবহার না করে, তাহলে branch/workflow version mismatch; যদি new step-এ 401 হয়, Secret value না দেখে Supabase token validity/expiry এবং সঠিক token update নিশ্চিত করতে হবে; যদি 403 হয়, project scope ও permissions সংশোধন করতে হবে।
3. Referral processor ও provisioning blockers আলাদা কাজ হিসেবে রেকর্ড থাকবে; Auth workflow run-এর সঙ্গে মেশানো যাবে না।
4. Login Release false থাকবে; OWNER/ADMIN বাস্তব login এবং server-side Owner-only denial tests PASS না হওয়া পর্যন্ত release নয়। Production migration, wallet/payment বা top-up করা হয়নি।

## ৩ ডিসেম্বর ২০২৬ — পুনরায় GitHub Actions Run তালিকা যাচাই (সর্বশেষ API snapshot)

- Audit শুরুতে branch head ছিল `43fe18bd5fd3e657dce4dc28a51bed498d8c25ef`; এই আপডেটের পর handover-এর নতুন verified branch head/commit: `c4a846e5bc0f00881107bab87d9cd6caf2c7786c`।
- GitHub Actions API-তে branch-filtered run list (per_page=100; total_count=299) পুনরায় পরীক্ষা করা হয়েছে। সর্বশেষ দৃশ্যমান run-গুলোর মধ্যে নতুন PAT-only workflow source commit `7715a58...` / cleanup `ae7cec...`-এর পর কোনো নতুন manual `workflow_dispatch` run নেই। তাই নতুন token দিয়ে API access সফল হয়েছে কি না এখনো প্রমাণিত নয়।
- সর্বশেষ Auth workflow run #10, ID `46934918483`, event `push`, commit `4544d242ad38750840d2e9660cd81b90e8d6b140`, failure, attempt 1। এটি পুরোনো “configured PAT fallback” step-সহ workflow revision; নতুন PAT-only step-সহ run নয়।
- Auth runs #7 (ID `46932747473`), #8 (ID `46933227271`), #10 আলাদা run ID এবং প্রত্যেকটি attempt 1; এগুলো একই run-এর পুনরায় attempt নয়। তবে একই Auth configuration stage-এ বারবার push-triggered run হওয়ায় কাজের পুনরাবৃত্তি হয়েছে। Run #9 ID `46933627128` API snapshot-এ এখনও queued; এই audit-এ cancel করা হয়নি এবং পুনরায় trigger করা হবে না।
- Role Gate deploy Run #6 ID `46930617017` success; পূর্বে Run #5-ও success হিসেবে নথিভুক্ত। Role Gate পুনরায় deploy করার প্রয়োজন নেই, যতক্ষণ না function source/config বদলায়।
- Auth Security Source Checks #149 failure-এর পর #150 ID `46930806089` success — পরবর্তী সফল run দ্বারা superseded।
- Provisioning #14 ID `46930584761` failure: `NEW_APP_AUTH_REDIRECT_URL` অনুপস্থিত। Referral Processor #21–#23 failure: `public.process_eligible_referrals()` function অনুপস্থিত। এই দুটি blocker আলাদা; Auth PAT issue নয়।
- DB Safety Pipeline #126 failure-এর পর #127 success; এই workflow-এর পরবর্তী সফলতা Production migration apply হয়েছে এমন প্রমাণ নয়।
- নিরাপত্তা সিদ্ধান্ত অপরিবর্তিত: Login Release disabled; OWNER/ADMIN actual login ও server-side authorization/denial tests PASS না হওয়া পর্যন্ত enable নয়। Production migration, wallet/payment/top-up নয়। Role Gate অকারণে redeploy নয়। কোনো নতুন token বা অর্থপ্রদান চাওয়া হয়নি।
- পরবর্তী পদক্ষেপ: নতুন PAT-only workflow-এর প্রকৃত manual run হলে তার run ID/log পরীক্ষা; নতুন run দৃশ্যমান না হওয়া পর্যন্ত নতুন code retry/dispatch নয়। Referral function এবং provisioning redirect secret-এর কাজ আলাদা ট্র্যাকে থাকবে।

## ৩ ডিসেম্বর ২০২৬ — Live Hosting ও stale workflow cleanup যাচাই

### Vercel production hosting
- Vercel project `master-world-vip-new`, project ID `prj_BgT1BRMcw5XEbgd0Cy5LrB1Fn3Uv`; production deployment ID `dpl_3YF4PTNmWuKNxKXzBT1EMeMdZsLA` state `READY`, target `production`।
- Canonical domain `https://master-world-vip-new.vercel.app` project-এ attached এবং `verified=true`; public fetch-এ homepage ও OWNER/ADMIN/MEMBER/Explore Services routes reachable।
- Production deployment-এর Git metadata commit `c1850d13f17da1da15447ad40b5e73a6ad063be6`; deploy branch `clean-rebuild-master-world-vip`। Current branch-এর পরবর্তী 22 commits-এর file diff-এ app runtime source পরিবর্তন নেই; শুধু workflow configuration ও handover documentation। তাই অকারণে একই app build redeploy করা হয়নি।
- গত 24 ঘণ্টার Vercel runtime error query-তে কোনো runtime error পাওয়া যায়নি। এটি login/backend acceptance test-এর বিকল্প নয়।
- Vercel project-এর deployment metadata GitHub repo উল্লেখ করলেও `open_deployments` connector project-টিকে repository-linked হিসেবে resolve করতে পারেনি। তাই automatic GitHub-to-Vercel deploy connection আলাদাভাবে verified নয়; canonical public domain live/verified আছে।

### Live app বাস্তব অবস্থা
- Homepage, OWNER, ADMIN, MEMBER, Explore Services page public fetch-এ সফলভাবে খোলা গেছে।
- OWNER/ADMIN/MEMBER pages স্পষ্টভাবে দেখায়: Supabase Auth release হয়নি এবং login disabled। এটিই নিরাপদ বর্তমান অবস্থা।
- Production deployment commit `c1850d13...`-এ `app/shared/config.js`-এর `anonKey` ফাঁকা এবং `authReleaseEnabled:false`; current branch config-ও একই। তাই browser Supabase client এখনও সম্পূর্ণ configured নয়।
- Homepage নিজেই এটিকে UI preview বলে এবং real order/task/payment/earning চালু আছে—এমন দাবি করে না। Backend integration ও end-to-end acceptance tests বাকি। Domain live হওয়া মানে সম্পূর্ণ platform operations live হওয়া নয়।

### Duplicate Auth workflow cleanup
- পুরোনো `.github/workflows/configure-new-app-auth.yml`-এ legacy `SUPABASE_ACCESS_TOKEN` fallback এবং push trigger ছিল; এটি নতুন PAT-only manual workflow-এর পাশাপাশি বিভ্রান্তি/duplicate run তৈরি করতে পারত।
- পুরোনো duplicate workflow delete করা হয়েছে commit `30c8a8d6c920159ae5b74cb977abce133354534f`। Canonical `.github/workflows/deploy-role-gate.yml` PAT-only manual workflow অক্ষত রাখা হয়েছে।
- এই deletion commit নিজে Auth setup বা Role Gate deploy করে না। কোনো workflow dispatch/retry করা হয়নি; GitHub connector-এ dispatch action উপলব্ধ ছিল না।
- পরবর্তী verified কাজ: canonical manual Auth workflow-এর একবারের post-fix run প্রয়োজন। তা না হওয়া পর্যন্ত PAT PASS, Supabase browser key, Auth URL/origin setup সফল বলা যাবে না।

### Release boundary
- Public website/domain reachable ও Vercel production deployment READY; app UI preview অবস্থায়।
- Login Release disabled; OWNER/ADMIN/MEMBER actual password login এবং server-side role authorization/denial tests PASS না হওয়া পর্যন্ত enable নয়।
- Referral Processor missing function এবং Provisioning missing `NEW_APP_AUTH_REDIRECT_URL` আলাদা unresolved blockers।
- কোনো production migration, wallet/payment/top-up, Role Gate redeploy বা পুরোনো backup rerun করা হয়নি।

- Cleanup-এর পর Actions API run list আবার পরীক্ষা করা হয়েছে: নতুন Auth configuration run তৈরি হয়নি; পুরোনো Run #9 এখনও queued এবং নতুন retry হয়নি। তাই cleanup-এর পর কোনো অপ্রত্যাশিত নতুন Auth/Role Gate run নেই।
- এই live-hosting audit-এর handover সর্বশেষ update commit: `79529e3161de451f0dd6f4c2084155dcdd5e75af`; branch head read-back-এ একই SHA নিশ্চিত।
