# MASTER WORLD VIP — নতুন অ্যাপ নির্মাণ লগ

তারিখ: ৩০ নভেম্বর ২০২৬

## প্রথম ধাপ: নতুন অ্যাপের ভিত্তি
- নতুন isolated Git branch: `new-master-world-vip-app`
- Base branch: `main`
- নতুন অ্যাপের ফোল্ডার: `new-app/`
- নতুন ফাইল: `README.md`, `index.html`, `styles.css`, `app.js`
- Commit sequence:
  - `55a8f58a09f0616cd7ca06c5e63a208599324006` — app scope and safety README
  - `7e1cae92dcdab6beb829ebc3f0004d1effca4d20` — responsive app shell and OWNER/ADMIN/MEMBER entry cards
  - `76ee3035583948c3168b6476a4c280d582ba84c4` — dark navy/gold responsive styling
  - `4986289fc6db0fd015ef7d4fa8471a813e6ed276` — role selection interaction with explicit non-live-auth notice

## Safety and current limitations
- Existing `main` branch and published GitHub Pages are unchanged.
- Production Supabase project `lztbbrzeuyjkuiyzrsxp` was not accessed or changed.
- Staging Supabase project `awatzrapqrteybgspqlq` was not accessed or changed.
- No old app, repository, database, Auth account, secret, payment, wallet or customer data was deleted.
- Login is not connected to Supabase or any backend. The UI intentionally does not fake a successful login.
- No real deployment or live application URL is claimed. This is the first source-code foundation on an isolated branch.

## Next steps
1. Review the new app preview and approve the visual direction.
2. Establish a separate new Staging backend/environment.
3. Implement OWNER, ADMIN and MEMBER authentication and permission isolation; verify each role independently.
4. Add the new automatic work system only after role security tests pass.


## দ্বিতীয় ধাপ: ভবিষ্যৎ Update ব্যবস্থা (v0.2.0)
- অ্যাপের ভিতরে version display ও Update Check panel যুক্ত।
- GitHub branch-এর `new-app/version.json` manifest no-cache fetch করে নতুন সংস্করণ পরীক্ষা করে।
- নতুন version পাওয়া গেলে release note দেখায়; user-এর click ছাড়া reload হয় না।
- `new-app/CHANGELOG_BN.md` release history রাখে।
- এটি এখন update-check/reload foundation; hosting deployment pipeline এখনো configure হয়নি।
- Commit SHA এই update-এর পর নিচে read-back verification করে যুক্ত করতে হবে।

- UI/logic/version assets update commit sequence:
  - `b30aae13500e085aaf4578919afcb8497cfa384e` — in-app version/update controls
  - `8e6ea5978739597345c58a98c5faf2f868d3dc12` — manifest-based update checker
  - `56d4a716ece88653da1eae5db48df2d0f91f7217` — update panel styling
  - `3d7e78c134ca73501738e418e8fbd8ea4928d940` — version manifest v0.2.0
  - `7d52ad1707c05e2917a10c6079c17ddcba268d0b` — Bengali changelog
- Read-back verification: index, app.js, styles.css, version.json, CHANGELOG_BN.md, README and this log fetched successfully from the working branch.
- Current update mechanism status: version-check + release note + user-confirmed reload are present in source; live update delivery remains dependent on publishing the branch build to a hosting target. No live deployment claimed.


## ৩০ নভেম্বর ২০২৬ — নতুন Database তৈরির পুনঃচেষ্টা
- Organization: `MASTER-WORLD-VIP-STAGING` (`ptylctclxanruaabqahi`)।
- Supabase cost quote: `$0/month`।
- নতুন project `MASTER-WORLD-VIP-NEW` / region `ap-south-1` তৈরি করার চেষ্টা করা হয়েছে।
- Supabase response: এই organization-এ user-এর Free Plan active project limit 2/2 পূর্ণ; আরও project তৈরি করতে আগে একটি project delete/pause করতে হবে অথবা plan upgrade করতে হবে।
- Supabase connector-এ project delete action উপলভ্য নয়; আগের Staging pause attempt-ও Permission Denied দিয়েছিল। তাই কোনো পুরোনো project delete/pause হয়নি এবং নতুন database তৈরি হয়নি।
- Real OWNER/ADMIN/MEMBER authentication, database schema, RLS ও role test এখনো শুরু করা যায়নি; database না থাকায় কোনো fake login তৈরি করা হয়নি।
- পরবর্তী বাধা: Supabase account থেকে একটি পুরোনো project pause/delete করার কার্যকর অনুমতি বা plan limit change; এরপর নতুন project create করে database/auth implement করতে হবে।


## ৩০ নভেম্বর ২০২৬ — Role SQL নিরাপত্তা পর্যালোচনা (source-only)
- `new-app/database/001_initial_roles.sql` নতুন Project-এর জন্য পুনরায় পর্যালোচনা ও harden করা হয়েছে।
- পরিবর্তন: role helper functions non-exposed `private` schema-তে; function grants সীমিত; self-role change বন্ধ; শেষ OWNER demotion বন্ধ; concurrent role-change race কমাতে role table lock; profile updated_at server trigger-এ নিয়ন্ত্রণ; client-এর direct role mutation বন্ধ; RLS policies পুনর্গঠন।
- GitHub commit: `2373424c9ea7410f2907286aba38c32c0ab2d646`।
- শুধু GitHub source update হয়েছে; Supabase database-এ SQL চালানো হয়নি। নতুন Project-এ clean schema যাচাই ও migration review বাকি।
- Supabase project discovery-তে linked account দুটিতেই `projects: []` এসেছে। পূর্বের recorded result অনুযায়ী Free plan-এর 2/2 active-project limit পূর্ণ; নতুন project তৈরি করতে একটি পুরোনো project pause/delete অথবা আলাদা Supabase organization/account প্রয়োজন হতে পারে। কোনো পুরোনো project pause/delete করা হয়নি।
- পরবর্তী বাধা: নতুন Supabase organization/account বেছে নেওয়া/তৈরি করা অথবা পুরোনো project pause করার স্পষ্ট অনুমতি ও কার্যকর connector access। Non-zero cost হলে আগে খরচ জানিয়ে সম্মতি নিতে হবে।
- Real Auth users, live login, database RLS tests: এখনো 0/3; কোনো completion claim নয়।
