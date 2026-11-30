# MASTER WORLD VIP — OWNER / ADMIN / MEMBER Role Mapping Repair Checklist

**উদ্দেশ্য:** আগামী সেশনে এখান থেকেই কাজ শুরু করা; Gmail Secret যাচাই পুনরায় না করে Supabase-এর অনুপস্থিত `public.user_roles` foundation নিরাপদে প্রস্তুত, পরীক্ষা এবং অনুমোদন-সাপেক্ষে প্রয়োগের কাজ এগিয়ে নেওয়া।

**প্রকল্প:** MASTER WORLD VIP — NEW Supabase project  
**Repository:** `rakib12301111-droid/master-world-vip`  
**কাজের Branch:** `clean-rebuild-master-world-vip`  
**Supabase Project Ref:** `arjgfuerunsxkonfkord`  
**Migration source:** `supabase/migrations/20261130120000_secure_role_auth_foundation.sql`  
**Diagnostic workflow:** `.github/workflows/verify-role-gmail-mapping.yml`

---

## 1. বর্তমান নিশ্চিত অবস্থা

- [x] GitHub Secrets-এ OWNER, ADMIN ও MEMBER-এর তিনটি Gmail Secret উপস্থিত—Actions log-এ যাচাই সফল।
- [x] তিনটি Secret-এর ইমেইল নির্ধারিত ঠিকানার সঙ্গে মিলে এবং একে অপরের থেকে আলাদা—Secret validation সফল।
- [x] Role verification workflow-কে এমনভাবে আপডেট করা হয়েছে যাতে প্রতিটি role আলাদা status দেখায় এবং secret value প্রকাশ না করে।
- [x] Diagnostic workflow read-only; এটি schema, Auth user বা role row পরিবর্তন করে না।
- [ ] Live Supabase role mapping সফল নয়।
- [ ] `public.user_roles` target database-এ অনুপস্থিত—এটাই সর্বশেষ যাচাইকৃত ব্যর্থতার কারণ।
- [ ] OWNER, ADMIN ও MEMBER-এর Auth user/UUID এবং role row-এর মিল এখনো প্রমাণিত নয়।

### সর্বশেষ যাচাইকৃত GitHub Actions ফলাফল

- Workflow run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46533813954
- Gmail Secret validation: **SUCCESS**
- Database check: **FAIL**
- Log-এর নির্দিষ্ট ফল: `ROLE FOUNDATION NOT INSTALLED` — `public.user_roles` অনুপস্থিত।
- Log নিশ্চিত করেছে: কোনো schema, Auth user, role বা migration-history পরিবর্তন করা হয়নি।
- এই Run diagnostic code-এর কাজ যাচাই করে; database fix বা role mapping completion প্রমাণ করে না।

## 2. সংশ্লিষ্ট Migration source-এর নোট

ফাইল: `supabase/migrations/20261130120000_secure_role_auth_foundation.sql`

Source-এ রয়েছে:
- `public.user_roles`: `auth.users(id)`-এর সঙ্গে UUID foreign key; অনুমোদিত role কেবল OWNER, ADMIN, MEMBER।
- `user_roles`-এ RLS enable ও force; public/anon/authenticated access revoke; service_role-কে grant।
- `public.profiles` টেবিল ও owner-only read/update policy।
- Client-side role self-assignment বা public signup/self-promotion অনুমোদন করা হয়নি।
- Edge Function-এর role gate-এ JWT যাচাই করে server-side service_role ব্যবহারের নির্দেশ আছে।

**সতর্কতা:** Migration source-এ `profiles`-ও তৈরি করা হয়। Apply-এর আগে target database-এ `profiles` আগে থেকেই আছে কি না, থাকলে column/constraint/policy compatibility এবং existing data preservation পরীক্ষা করতে হবে। শুধু `user_roles` অনুপস্থিত বলে পুরো migration অন্ধভাবে চালানো যাবে না।

## 3. আগামী সেশনের কাজের তালিকা — এই ক্রমে

### ধাপ A — Repository ও target পুনরায় নিশ্চিত করা
- [ ] Handover এবং এই checklist পড়া।
- [ ] Branch `clean-rebuild-master-world-vip` এবং target ref `arjgfuerunsxkonfkord` নিশ্চিত করা।
- [ ] Migration source ও diagnostic workflow-এর বর্তমান commit/version fetch করে দেখা।
- [ ] কোনো পুরোনো Supabase project/ref-এ কাজ হচ্ছে না তা নিশ্চিত করা।

### ধাপ B — Backup ও Restore safety gate
- [ ] নতুন target project-এর জন্য বর্তমান/নতুন encrypted backup তৈরি করার workflow ও secret availability যাচাই।
- [ ] Backup artifact বাস্তবে তৈরি হয়েছে কি না এবং encrypted file অক্ষত কি না যাচাই।
- [ ] Encryption passphrase ব্যবহার করে isolated disposable PostgreSQL-এ restore test সফল করা।
- [ ] Backup artifact-এর retention/expiry ও restore reference নথিভুক্ত করা।
- [ ] পুরোনো ২৬ নভেম্বরের backup artifact-কে বর্তমান recoverable backup ধরে নেওয়া যাবে না; তার ৭ দিনের retention ছিল। নতুন backup/restore evidence নিতে হবে।
- [ ] Secret/password/token/passphrase কখনো log বা handover-এ লেখা যাবে না।

### ধাপ C — Migration review ও non-production test
- [ ] Migration SQL সম্পূর্ণ পর্যালোচনা; RLS, grants, FK, policy ও নিরাপত্তা যাচাই।
- [ ] Target-এর বর্তমান schema inventory—বিশেষত `public.profiles`, `public.user_roles` ও সংশ্লিষ্ট objects—read-only ভাবে সংগ্রহ।
- [ ] Migration disposable PostgreSQL-এ চালিয়ে table/policy/grant behavior পরীক্ষা।
- [ ] Existing profiles বা অন্য object-এর সঙ্গে conflict/data-loss ঝুঁকি থাকলে আগে migration source সংশোধন ও পুনরায় disposable test।
- [ ] Supabase CLI dry-run/preview চালানো: `apply_migrations=no`; log-এ স্পষ্টভাবে নিশ্চিত করা যে কোনো migration push হয়নি।
- [ ] Dry-run-এ কেবল প্রত্যাশিত migration/target দেখানো হচ্ছে কি না যাচাই।
- [ ] সব test ও review evidence handover-এ লিখে রাখা।

### ধাপ D — Production apply gate (বন্ধ থাকবে)
- [ ] বর্তমান recoverable encrypted backup ও সফল restore test প্রমাণিত না হওয়া পর্যন্ত apply নয়।
- [ ] Dry-run সফল ও migration review সম্পূর্ণ না হওয়া পর্যন্ত apply নয়।
- [ ] ব্যবহারকারীর পৃথক স্পষ্ট অনুমোদন ছাড়া কোনো Production schema change নয়।
- [ ] অনুমোদনের নির্দিষ্ট বাক্য: `APPLY-MASTER-WORLD-VIP-MIGRATIONS`
- [ ] এই checklist বা GitHub commit-কে apply অনুমোদন হিসেবে গণ্য করা যাবে না।
- [ ] অনুমোদন না পাওয়া পর্যন্ত `NEW_SUPABASE_DB_URL`-এ কোনো write/apply, manual SQL create, migration-history repair বা Auth/role row insert/update নয়।

### ধাপ E — অনুমোদিত apply-এর পর verification
- [ ] কেবল নির্দিষ্ট অনুমোদিত migration apply করা।
- [ ] Supabase-এ `public.user_roles` এবং `public.profiles` উপস্থিতি read-back করে যাচাই।
- [ ] RLS enabled/forced এবং grants/policies প্রত্যাশামতো আছে কি না পরীক্ষা।
- [ ] OWNER, ADMIN, MEMBER—প্রত্যেকের Supabase Auth user আছে কি না যাচাই।
- [ ] প্রতিটি Auth user-এর UUID-এর সঙ্গে সঠিক role row মেলে কি না যাচাই।
- [ ] Diagnostic workflow পুনরায় চালিয়ে তিনটি status-ই `OK` নিশ্চিত করা।
- [ ] আলাদা login/role-permission test চালানো; Gmail Secret PASS-কে login PASS বলা যাবে না।
- [ ] Run URL, commit, migration version, ফলাফল ও বাকি সমস্যা handover-এ যোগ করা।

## 4. নির্ধারিত Gmail পরিচয় (শুধু mapping reference)

- OWNER: `r94043908@gmail.com`
- ADMIN: `rakib12301111@gmail.com`
- MEMBER: `r01609066610@gmail.com`

এগুলো public identifier হিসেবে প্রয়োজনীয় mapping reference মাত্র। কোনো password বা credential এখানে রাখা যাবে না। Gmail password এবং Supabase Auth password এক জিনিস নয়; কোনো Gmail password repository, workflow log বা GitHub Secret-এ সংরক্ষণ করা যাবে না।

## 5. সংশ্লিষ্ট সরাসরি GitHub লিংক

- Role Gmail workflow: https://github.com/rakib12301111-droid/master-world-vip/actions/workflows/verify-role-gmail-mapping.yml
- সর্বশেষ diagnostic Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46533813954
- Migration source: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/supabase/migrations/20261130120000_secure_role_auth_foundation.sql
- Project handover: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/PROJECT_HANDOVER_MASTER_BN.md

## 6. আগামী সেশনের প্রথম কাজ

**প্রথমে নতুন target project-এর Backup + isolated Restore test-এর বর্তমান evidence যাচাই/তৈরি করতে হবে।** এরপর Migration source ও target schema review, disposable test এবং `apply_migrations=no` dry-run। Production apply gate বন্ধ থাকবে যতক্ষণ না ব্যবহারকারী আলাদা করে `APPLY-MASTER-WORLD-VIP-MIGRATIONS` অনুমোদন দেন।

**শেষ অবস্থা:** Gmail Secret validation সফল; Supabase Role Foundation অনুপস্থিত; Role Mapping NOT VERIFIED; Production migration NOT APPLIED.
