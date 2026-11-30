# MR RAKIB NEW PROJECT MASTER
## MASTER WORLD VIP — নতুন প্রকল্পের মূল নিয়ন্ত্রণ ফাইল

**প্রকল্প:** MASTER WORLD VIP — Fresh Build  
**কাজের শাখা:** `new-master-world-vip-app`  
**নথির নাম:** `MR_RAKIB_NEW_PROJECT_MASTER_BN.md`  
**সর্বশেষ হালনাগাদ:** 2026-11-30  
**নীতি:** পুরোনো বাস্তবায়ন পুনর্ব্যবহার নয়; কেবল ঐতিহাসিক নথি সংরক্ষণ।

---

## ১. প্রকল্পের লক্ষ্য

নতুন করে একটি নিরাপদ MASTER WORLD VIP অ্যাপ তৈরি করা। প্রথম পর্যায়ে কেবল তিনটি Role/Login তৈরি ও যাচাই হবে:

1. OWNER — সর্বোচ্চ মালিকানা ও নিয়ন্ত্রণ।
2. ADMIN — OWNER-প্রদত্ত সীমিত প্রশাসনিক অনুমতি।
3. MEMBER — সাধারণ সদস্যের অনুমতি।

এই তিনটি বাস্তব Login, Role authority, এবং permission tests সফল না হওয়া পর্যন্ত অন্য কোনো ফিচার চালু বা যোগ করা হবে না।

## ২. বাধ্যতামূলক কাজের তালিকা ও বর্তমান অবস্থা

| কাজ | অবস্থা | প্রমাণ/পরবর্তী পদক্ষেপ |
|---|---|---|
| নতুন Supabase Database/Project | BLOCKED | Free Plan-এ ২/২ Project slot ব্যবহৃত। নতুন Project তৈরি হয়নি। |
| OWNER বাস্তব Login | NOT STARTED | নতুন Auth ও database প্রয়োজন; এখনো কোনো বাস্তব OWNER account তৈরি/পরীক্ষা হয়নি। |
| ADMIN বাস্তব Login | NOT STARTED | OWNER থেকে server-side role assignment ও permission test প্রয়োজন। |
| MEMBER বাস্তব Login | NOT STARTED | নতুন Auth ও member permission test প্রয়োজন। |
| পুরোনো Project স্থায়ী Delete | NOT COMPLETED | সংযুক্ত Supabase connector-এ delete action নেই; pause চেষ্টা Permission Denied হয়েছে। |
| In-app Update System | SOURCE IMPLEMENTED / NOT DEPLOYED | নতুন শাখায় version manifest, update checker, changelog ও validation workflow আছে; live app deployment হয়নি। |

**গুরুত্বপূর্ণ:** কোনো কাজকে COMPLETED বলা যাবে না যতক্ষণ বাস্তব ফলাফল/পরীক্ষার প্রমাণ নেই।

## ৩. নতুন Database তৈরি করার শর্ত

- নতুন Supabase Project-এর নাম: `MASTER-WORLD-VIP-NEW`
- Organization: `MASTER-WORLD-VIP-STAGING`
- Organization ID: `ptylctclxanruaabqahi`
- Region প্রস্তাব: `ap-south-1`
- সর্বশেষ যাচাইকৃত খরচ: Free Plan quote ছিল `$0/month`।
- বর্তমান বাধা: Free Plan-এর ২টি active project slot পূর্ণ।
- পুরোনো Project pause করার connector অনুরোধ Permission Denied হয়েছে।
- পুরোনো Project স্থায়ী delete করার connector action পাওয়া যায়নি।

Slot খালি না হওয়া বা উপযুক্ত Supabase access না পাওয়া পর্যন্ত নতুন Project তৈরি, SQL, migration বা Auth setup চালানো যাবে না। কোনো credential/password এই নথিতে লেখা যাবে না।

## ৪. তিনটি Role-এর নিরাপত্তা নীতি

- Role authority অবশ্যই server/database-side হবে; browser/local storage থেকে role বিশ্বাস করা যাবে না।
- Default deny: অনুমতি স্পষ্টভাবে না থাকলে access বন্ধ।
- নতুন account কখনো নিজে OWNER বা ADMIN হতে পারবে না।
- কেবল OWNER অনুমোদিত server-side প্রক্রিয়ায় ADMIN/MEMBER role দিতে পারবে।
- ADMIN OWNER তৈরি, পরিবর্তন বা demote করতে পারবে না।
- MEMBER admin/owner data বা management action পাবে না।
- Role পরিবর্তনের audit log থাকতে হবে।
- RLS/permission tests ছাড়া production launch নয়।

## ৫. গ্রহণযোগ্যতা পরীক্ষা (Acceptance Tests)

প্রতিটি বাস্তব account দিয়ে পরীক্ষা ও প্রমাণ সংরক্ষণ করতে হবে:

- OWNER login সফল; OWNER-only page/action অনুমোদিত।
- ADMIN login সফল; কেবল অনুমোদিত admin action সম্ভব।
- MEMBER login সফল; কেবল member scope সম্ভব।
- MEMBER থেকে ADMIN/OWNER escalation ব্যর্থ।
- ADMIN থেকে OWNER escalation বা OWNER management ব্যর্থ।
- অননুমোদিত database/API request প্রত্যাখ্যাত।
- logout/session expiry-এর পর private data আর পাওয়া যায় না।
- প্রতিটি পরীক্ষার ফল, তারিখ, environment ও সংশ্লিষ্ট commit লিখতে হবে।

## ৬. পুরোনো Project ও পুরোনো বাস্তবায়ন

ব্যবহারকারীর নির্দেশ: পুরোনো Project স্থায়ীভাবে Delete করতে হবে এবং পুরোনো app/database implementation নতুনটিতে পুনর্ব্যবহার করা যাবে না।

বর্তমান বাস্তব অবস্থা:
- পুরোনো Supabase project `awatzrapqrteybgspqlq` (Staging) এখনো delete হয়েছে বলে কোনো প্রমাণ নেই।
- পুরোনো Supabase project `lztbbrzeuyjkuiyzrsxp` (Production) এখনো delete হয়েছে বলে কোনো প্রমাণ নেই।
- পুরোনো GitHub Pages site এখনো বিদ্যমান: https://rakib12301111-droid.github.io/master-world-vip/
- কোনো deletion সফল হয়েছে বলে দাবি করা যাবে না।
- এই নথি ও ঐতিহাসিক handover কেবল রেকর্ড; এগুলো থেকে পুরোনো code/schema/migrations/policies/RPC নতুন app-এ কপি করা নিষিদ্ধ।
- স্থায়ী deletion irreversible হতে পারে; delete করার আগে Supabase dashboard-এ সঠিক project ID নিশ্চিত করতে হবে। ভুল project delete করা যাবে না।

## ৭. Update System

নতুন শাখায় source-level update foundation তৈরি করা হয়েছে:
- `new-app/version.json` — version manifest
- `new-app/app.js` — manifest check ও user-confirmed reload
- `new-app/CHANGELOG_BN.md` — বাংলা changelog
- `new-app/index.html`, `new-app/styles.css` — update UI
- `.github/workflows/new-app-validation.yml` — JavaScript syntax ও version manifest validation

বর্তমান app version: `0.2.0`।

**সীমাবদ্ধতা:** এগুলো source repository-তে আছে; নতুন app live deploy হয়নি। তাই update notification এখনো live user-facing feature নয়। ভবিষ্যৎ update-এ version manifest, changelog, validation, deployment ও rollback পরীক্ষা করতে হবে।

## ৮. কাজের ক্রম

1. Supabase-এ নিরাপদে একটি project slot খালি করা বা অনুমোদিত নতুন organization/plan access নিশ্চিত করা।
2. `MASTER-WORLD-VIP-NEW` database তৈরি; status `ACTIVE_HEALTHY` না হওয়া পর্যন্ত পরবর্তী ধাপ নয়।
3. একেবারে নতুন Auth/schema/RLS তৈরি; পুরোনো implementation কপি নয়।
4. OWNER বাস্তব Login ও permission test।
5. OWNER কর্তৃক ADMIN তৈরি; ADMIN বাস্তব Login ও সীমা পরীক্ষা।
6. MEMBER বাস্তব Login ও সীমা পরীক্ষা।
7. সব acceptance test-এর প্রমাণ handover-এ যোগ।
8. Update system deployment ও update/rollback পরীক্ষা।
9. কেবল তখনই পরবর্তী feature scope বিবেচনা।

## ৯. প্রথম পর্যায়ে নিষিদ্ধ/বহির্ভূত

Auto Work, customer orders, wallet, payment, referral, earning, commission, payout বা অন্য কোনো business module এই পর্যায়ে যোগ করা যাবে না। OWNER/ADMIN/MEMBER login ও permission gate পাস করার আগে এগুলো শুরু নয়।

## ১০. প্রমাণ ও পরিবর্তন রেকর্ড

- New app branch: https://github.com/rakib12301111-droid/master-world-vip/tree/new-master-world-vip-app/new-app
- Blueprint: https://github.com/rakib12301111-droid/master-world-vip/blob/new-master-world-vip-app/NEW_MASTER_WORLD_VIP_BLUEPRINT_BN.md
- Historical handover: https://github.com/rakib12301111-droid/master-world-vip/blob/new-master-world-vip-app/PROJECT_HANDOVER_MASTER_BN.md

এই ফাইল প্রতিটি গুরুত্বপূর্ণ কাজের পর বাস্তব ফলাফল, commit SHA, test evidence, blocker ও পরবর্তী একটিমাত্র পদক্ষেপ দিয়ে আপডেট করতে হবে। পুরোনো সফলতার দাবি নতুন প্রকল্পের প্রমাণ হিসেবে ব্যবহার করা যাবে না।


## ১১. Role Database Migration প্রস্তুতি (2026-11-30)

নতুন implementation-এর জন্য fresh SQL migration source তৈরি হয়েছে:
- `new-app/database/001_initial_roles.sql`
- Commit: `45cb836395aac933b303b6546ece765421c545d6`
- এতে `profiles`, `user_roles`, `role_audit_log`, Auth signup-এ default MEMBER assignment, OWNER-only role assignment function, এবং RLS policies সংজ্ঞায়িত।
- OWNER bootstrap কেবল নতুন project-এর database owner/operator দ্বারা প্রথম Auth user UUID বসিয়ে একবার চালাতে হবে; কোনো public OWNER bootstrap endpoint নেই।

**সতর্কতা:** SQL ফাইলটি GitHub source-এ প্রস্তুত; কোনো Supabase database-এ এখনো apply করা হয়নি। SQL apply, Auth signup, এবং OWNER/ADMIN/MEMBER login tests pending। Project slot blocker দূর না হওয়া পর্যন্ত এই migration execute করা যাবে না।


## ১২. মালিকের চূড়ান্ত নির্দেশ: পুরোনো Free Plan Organization সম্পূর্ণ অপসারণ

2026-11-30-এ ব্যবহারকারী স্পষ্ট করেছেন:
- পুরোনো Free Plan Organization `MASTER-WORLD-VIP-STAGING` (ID `ptylctclxanruaabqahi`) সম্পূর্ণভাবে delete করতে চান।
- এর অন্তর্গত সব পুরোনো Project, Database, Auth, Storage, server resources এবং পুরোনো app-এর operational footprint আর রাখতে চান না।
- নতুন MASTER WORLD VIP app ও নতুন database-ই হবে একমাত্র চালু implementation।
- পুরোনো code/schema/migrations/policies/RPC নতুন app-এ reuse করা যাবে না।
- ব্যবহারকারী এই destructive cleanup-এর অনুমতি একাধিকবার দিয়েছেন; একই অনুমতি বারবার চাওয়া যাবে না।

**Execution limitation:** Supabase connector-এ organization delete বা project delete action পাওয়া যায়নি। Project pause action আগের চেষ্টায় Permission Denied হয়েছে। তাই এই নির্দেশ এখনো বাস্তবে কার্যকর হয়নি। কোনো deletion হয়েছে বলে দাবি করা নিষিদ্ধ। Dashboard/authorized owner access ছাড়া কাজটি সম্পন্ন হয়েছে বলা যাবে না।

**পরবর্তী অগ্রাধিকার:** অনুমোদিত Dashboard owner session দিয়ে পুরোনো Organization এবং তার সব resource-এর deletion সম্পন্ন/যাচাই; তারপর নতুন Organization/Project তৈরি করে OWNER → ADMIN → MEMBER বাস্তব login setup। Delete করার আগে dashboard-এ organization ID ও project ID মিলিয়ে নিতে হবে; ভুল করে নতুন app/repository বা নতুন resources delete করা যাবে না।
