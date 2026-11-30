# MASTER WORLD VIP — নতুন অ্যাপের মূল নকশা ও বাস্তবায়ন নিয়ন্ত্রণ নথি

**নথির অবস্থা:** নতুন নির্মাণের authoritative specification (v1.0)
**তারিখ:** ৩০ নভেম্বর ২০২৬
**Repository:** `rakib12301111-droid/master-world-vip`
**Working branch:** `new-master-world-vip-app`
**প্রথম delivery gate:** OWNER + ADMIN + MEMBER

> এই নথি নতুন অ্যাপের জন্য নতুন করে লেখা। পুরোনো অ্যাপের code, database schema, migrations, policies, RPC বা authentication implementation ব্যবহার করার অনুমতি নয়। পুরোনো handover কেবল historical/reference archive।

---

## 1. লক্ষ্য ও সীমা

MASTER WORLD VIP সম্পূর্ণ নতুন application হিসেবে তৈরি হবে। পুরোনো app-এর কোনো executable implementation নতুন app-এ কপি, import, patch বা continue করা হবে না। নতুন source structure, database schema, authentication flow, role model, policies, tests এবং deployment configuration আলাদা করে তৈরি করতে হবে।

প্রথম পর্যায়ে কেবল তিনটি role:
- **OWNER:** সর্বোচ্চ platform control; sensitive owner-only actions।
- **ADMIN:** অনুমোদিত operational administration; OWNER-only controls নয়।
- **MEMBER:** সাধারণ সদস্যের নিজস্ব account ও অনুমোদিত member area; admin/owner controls নয়।

প্রথম পর্যায়ের বাইরে: Auto Work, customer/order portal, wallet, payment, referral, commission, earning, analytics, marketing, subscription, automation এবং অন্য সব feature। Owner-এর তিন-role acceptance gate পাসের আগে এগুলো শুরু করা নিষিদ্ধ।

## 2. বাধ্যতামূলক নির্মাণনীতি

1. **Fresh implementation:** পুরোনো source code, SQL, migrations, policies, functions, RPC, UI logic বা auth settings reuse নয়।
2. **Security first:** UI-তে button লুকানো security নয়। প্রতিটি permission backend/database স্তরে enforce করতে হবে।
3. **Default deny:** কোনো role বা permission স্পষ্টভাবে অনুমোদিত না হলে access deny হবে।
4. **No self-promotion:** user নিজের role OWNER/ADMIN করতে পারবে না; ADMIN নিজেকে বা অন্যকে OWNER করতে পারবে না।
5. **Server-authoritative role:** client/browser থেকে পাঠানো role বা metadata-কে authority হিসেবে বিশ্বাস করা যাবে না।
6. **No fake success:** backend যুক্ত না থাকলে UI স্পষ্টভাবে “not connected/not live” দেখাবে; login সফল হয়েছে বলে দেখাবে না।
7. **Evidence required:** প্রতিটি কাজের code commit, migration result, test result এবং read-back evidence নথিভুক্ত হবে।
8. **No blind retries:** failure হলে exact error সংরক্ষণ, root cause নির্ণয়, approach পরিবর্তন, তারপর retest।
9. **No secrets in repository/chat:** password, service-role key, access token, DB URI, recovery code বা private key commit বা handover-এ রাখা যাবে না।
10. **No destructive cleanup without backup:** পুরোনো project/resource delete কেবল পৃথক inventory, recoverable backup verification ও প্রয়োজনীয় final confirmation/permission-এর পর; এই build document deletion authorization নয়।

## 3. তিনটি পৃথক প্রবেশপথ

নতুন অ্যাপে তিনটি স্পষ্ট entry point থাকবে:
- OWNER Login
- ADMIN Login
- MEMBER Login

প্রতিটি entry point একই trusted authentication service ব্যবহার করতে পারে, কিন্তু login-এর পরে server/database থেকে user-এর assigned role যাচাই করতে হবে। Entry page বেছে নিলেই role পাওয়া যাবে না।

**Login routing rule:**
- OWNER entry + authenticated OWNER → Owner dashboard। অন্য role → access denied; নিজের role-এর portal-এ ফেরার নির্দেশ।
- ADMIN entry + authenticated ADMIN → Admin dashboard। MEMBER/OWNER mismatch → access denied বা role-appropriate safe route; কোনো privilege escalation নয়।
- MEMBER entry + authenticated MEMBER → Member dashboard। ADMIN/OWNER mismatch → access denied বা role-appropriate safe route; member session দিয়ে admin/owner API call নিষিদ্ধ।

Account creation/invitation policy আলাদা করে define করতে হবে। Public sign-up কখনো OWNER বা ADMIN role তৈরি করতে পারবে না। OWNER bootstrap হবে controlled one-time process-এ, secret browser code-এ থাকবে না।

## 4. নতুন database/auth design — implementation blueprint

Database technology/environment নতুন Staging project তৈরি ও access যাচাইয়ের পর নিশ্চিত হবে। Supabase বেছে নেওয়া হলে নিচের নীতিগুলো নতুন করে implement করতে হবে; এগুলো পুরোনো schema-এর অনুলিপি নয়।

প্রস্তাবিত ন্যূনতম data model:

### 4.1 profiles
- `user_id`: auth identity-এর primary key/foreign key
- `username`: normalized unique username (যদি username login/product requirement হিসেবে নিশ্চিত হয়)
- `display_name`: user-facing name
- `created_at`, `updated_at`
- Password বা auth secret এখানে রাখা যাবে না।

### 4.2 user_roles
- `user_id`: এক user-এর role assignment-এর key
- `role`: allowlist constraint: OWNER, ADMIN, MEMBER
- `assigned_at`, `assigned_by`
- Role assignment শুধু trusted server-side procedure/Edge Function/controlled admin workflow দিয়ে হবে। Client-এর সরাসরি insert/update নিষিদ্ধ।
- প্রথম bootstrap-এ একটিমাত্র Owner assignment controlled, auditable ও one-time হবে।

### 4.3 role_audit_log
- actor, target user, old role, new role, action, timestamp, safe request context
- Password, token, session cookie, secret বা sensitive credential log করা যাবে না।
- Audit log mutation-ও protected থাকবে।

### 4.4 Authorization functions/policies
- Role-check helper security-definer হলে fixed safe search_path, minimal grants এবং recursion-safe implementation বাধ্যতামূলক।
- RLS প্রতিটি exposed table-এ enabled; policy explicit allowlist; default deny।
- OWNER-only operation শুধু OWNER; ADMIN operation শুধু অনুমোদিত ADMIN; MEMBER কেবল নিজের অনুমোদিত record।
- ADMIN কখনো OWNER role assign/change/delete করতে পারবে না। MEMBER কোনো role assign/change করতে পারবে না।
- Role lookup-এর জন্য client-supplied user_id দিয়ে অন্য user-এর role প্রকাশ করা যাবে না।

## 5. Security threat checklist

- Direct URL/route access দিয়ে অন্য portal খোলা যায় কি না।
- Browser devtools/API request দিয়ে অন্য role-এর action করা যায় কি না।
- Client request body-তে `role=OWNER` পাঠিয়ে privilege বাড়ানো যায় কি না।
- ADMIN নিজেকে OWNER বা অন্যকে OWNER করতে পারে কি না।
- MEMBER অন্য user-এর profile/private data দেখতে বা পরিবর্তন করতে পারে কি না।
- Expired session, logout, token refresh, password reset এবং disabled account সঠিকভাবে handle হয় কি না।
- RLS ছাড়া কোনো table/API exposure আছে কি না।
- Error response-এ secret, token, SQL detail বা private user data leak হয় কি না।
- Audit log tamper বা unauthorized read করা যায় কি না।

## 6. বাধ্যতামূলক acceptance tests

প্রতিটি test-এ test account ID (সংবেদনশীল নয় এমন internal reference), timestamp, environment, exact expected result, actual result, screenshot/log reference এবং PASS/FAIL লিখতে হবে। Password/token কখনো evidence-এ থাকবে না।

### OWNER
- [ ] OWNER entry দিয়ে বৈধ Owner account login সফল।
- [ ] Owner dashboard ও Owner-only control access সফল।
- [ ] OWNER role assignment/change শুধু অনুমোদিত flow-এ সফল।
- [ ] Logout ও session expiry-এর পর protected page/API বন্ধ।

### ADMIN
- [ ] ADMIN entry দিয়ে বৈধ Admin account login সফল।
- [ ] Admin dashboard ও অনুমোদিত Admin actions সফল।
- [ ] OWNER-only page/API access denied।
- [ ] Admin নিজেকে/অন্যকে OWNER করতে অক্ষম।
- [ ] Logout ও session expiry-এর পর protected page/API বন্ধ।

### MEMBER
- [ ] MEMBER entry দিয়ে বৈধ Member account login সফল।
- [ ] Member dashboard ও নিজের অনুমোদিত data access সফল।
- [ ] অন্য member-এর private data access denied।
- [ ] Admin ও Owner page/API access denied।
- [ ] Member role পরিবর্তন বা privilege escalation করতে অক্ষম।
- [ ] Logout ও session expiry-এর পর protected page/API বন্ধ।

### Cross-role negative tests
- [ ] OWNER credential দিয়ে ADMIN/MEMBER entry পরীক্ষা; assigned role ছাড়া privilege নয়।
- [ ] ADMIN credential দিয়ে OWNER entry পরীক্ষা; Owner access denied।
- [ ] MEMBER credential দিয়ে OWNER ও ADMIN entry পরীক্ষা; privileged access denied।
- [ ] Direct API/RLS tests দিয়ে একই deny result নিশ্চিত।
- [ ] তিনটি account-এর সফল login এবং forbidden action-এর প্রমাণ সংরক্ষিত।

**Release gate:** সব applicable test PASS এবং database policy review সম্পন্ন না হলে তিন-role system complete বলা যাবে না। যেকোনো FAIL থাকলে release gate বন্ধ থাকবে।

## 7. Delivery phases — strict order

### Phase 0 — clean environment
- [ ] নতুন project/environment-এর মালিকানা ও access যাচাই।
- [ ] পুরোনো Production/Staging থেকে পৃথক থাকার প্রমাণ।
- [ ] নতুন secrets/credentials secure configuration-এ রাখা।
- [ ] backup/restore plan ও rollback path লিখিত।

### Phase 1 — architecture and schema
- [ ] Auth provider ও account invitation policy final।
- [ ] নতুন schema ও constraints review।
- [ ] Role assignment bootstrap plan review।
- [ ] RLS/policies এবং threat checklist review।

### Phase 2 — build three role portals
- [ ] OWNER portal ও login flow।
- [ ] ADMIN portal ও login flow।
- [ ] MEMBER portal ও login flow।
- [ ] Server-side route/API authorization।

### Phase 3 — verification
- [ ] Positive tests 3/3 PASS।
- [ ] Cross-role negative tests PASS।
- [ ] RLS/API authorization tests PASS।
- [ ] Evidence captured and read-back verified।
- [ ] Owner reviews the result and explicitly accepts the three-role gate.

### Phase 4 — only after acceptance
Owner-এর নতুন scope confirmation পাওয়ার পর পরবর্তী feature-এর আলাদা specification তৈরি হবে। Auto Work বা অন্য পুরোনো feature স্বয়ংক্রিয়ভাবে scope-এ ঢুকবে না।

## 8. বর্তমান বাস্তব অবস্থা (৩০ নভেম্বর ২০২৬)

- Isolated Git branch: `new-master-world-vip-app`।
- `new-app/`-এ প্রথম UI/source foundation আছে: README, index.html, styles.css, app.js।
- বর্তমান UI-তে role entry cards আছে; এটি real authentication নয়।
- Supabase connector-এর Staging project pause/read permissions-এ Permission Denied পাওয়া গেছে; নতুন Supabase project এখনো তৈরি হয়নি।
- OWNER/ADMIN/MEMBER real login, database schema, RLS, backend authorization ও acceptance tests এখনো সম্পন্ন নয়।
- Main branch ও পুরোনো published site এই isolated branch-এর কাজের দ্বারা পরিবর্তিত হয়নি।
- কোনো পুরোনো Supabase project বা database delete করা হয়নি।

## 9. কাজের রেকর্ডের নিয়ম

প্রতিটি milestone শেষে এই নথি এবং `new-app/BUILD_LOG_BN.md` আপডেট করতে হবে:
- তারিখ ও environment
- পরিবর্তিত file/path এবং commit SHA
- migration/function/policy নাম ও result
- test ID, expected/actual, PASS/FAIL
- failure হলে exact non-secret error ও root cause
- rollback/backup status
- পরবর্তী একটিমাত্র next action

যে কাজের প্রমাণ নেই সেটিকে complete বলা যাবে না। পুরোনো handover থেকে কোনো feature নতুন build-এ complete হিসেবে copy করা যাবে না।

## 10. Owner-এর সিদ্ধান্ত লগ

- [x] পুরোনো OWNER/ADMIN/MEMBER implementation আর চালিয়ে যাওয়া হবে না।
- [x] নতুন অ্যাপ সম্পূর্ণ fresh implementation হবে।
- [x] পুরোনো code/schema/policies/RPC নতুন build-এ reuse করা যাবে না।
- [x] পুরোনো project details কেবল handover/archive reference।
- [x] প্রথম scope শুধু OWNER, ADMIN, MEMBER login ও secure role permissions।
- [x] তিন role-এর বাস্তব test PASS না হওয়া পর্যন্ত অন্য feature নয়।
- [ ] নতুন database/project তৈরি ও access verified।
- [ ] নতুন schema ও secure auth implemented।
- [ ] OWNER login/permissions verified।
- [ ] ADMIN login/permissions verified।
- [ ] MEMBER login/permissions verified।
- [ ] Cross-role negative tests PASS।
- [ ] Owner acceptance recorded।

---

**এই নথি নতুন অ্যাপের একক implementation specification। পুরোনো handover ইতিহাস সংরক্ষণ করবে; এই নথি নতুন কাজের নিয়ম নির্ধারণ করবে।**


## 11. ভবিষ্যৎ App Update ব্যবস্থা

- App version semantic format `MAJOR.MINOR.PATCH` হবে; বর্তমানে `0.2.0`।
- `new-app/version.json` হবে update manifest; version, release date, release notes এবং minimum supported version রাখবে।
- App start-এ manifest no-cache fetch হবে; network error হলে login/app ব্যবহার বন্ধ না করে update status দেখাবে।
- নতুন version পাওয়া গেলে user-কে release note ও “নতুন সংস্করণ চালু করুন” control দেখাবে; user-এর click ছাড়া reload/install হবে না।
- `new-app/CHANGELOG_BN.md`-এ প্রতিটি release-এর পরিবর্তন নথিভুক্ত হবে।
- GitHub Actions validation workflow app.js syntax ও version manifest JSON যাচাই করবে।
- এই mechanism update notification ও reload প্রস্তুত করে; এটি নিজে GitHub Pages deploy করে না। Deployment workflow/hosting switch কেবল নতুন backend ও role security acceptance-এর পরে আলাদাভাবে configure করতে হবে।
- কোনো update-এ database migration থাকলে আগে backup, staging migration, smoke test, rollback plan এবং তারপর production release বাধ্যতামূলক।
