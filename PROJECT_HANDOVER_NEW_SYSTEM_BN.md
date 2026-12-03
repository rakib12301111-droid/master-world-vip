# MASTER WORLD VIP — নতুন সিস্টেম Handover (বাংলা)

**এই ফাইলের উদ্দেশ্য:** নতুন MASTER WORLD VIP সিস্টেমের বর্তমান অবস্থা, OWNER-কেন্দ্রিক নিয়ন্ত্রণ, নিরাপত্তা, পরীক্ষা এবং পরবর্তী কাজের একমাত্র চলমান রেকর্ড।

**গুরুত্বপূর্ণ পৃথকীকরণ**
- পুরনো `PROJECT_HANDOVER_MASTER_BN.md` ফাইলটি পুরনো কাজের ইতিহাসের জন্য আলাদা থাকবে। এই নতুন Handover-এর কাজের তালিকা সেখানে মেশানো হবে না।
- পুরনো কাজ/ফিচারের তালিকা নতুন প্রজেক্টে এখন যুক্ত করা হবে না।
- নতুন সিস্টেমের নিয়ন্ত্রণ ও নিরাপত্তা পূর্ণাঙ্গভাবে বাস্তব পরীক্ষায় যাচাই হওয়ার পর, ব্যবহারকারীর অনুমোদন নিয়ে পুরনো কাজের তালিকা পর্যালোচনা করে যুক্ত করার পরিকল্পনা।
- কোনো কোড/ফাইল তৈরি হওয়া, workflow সফল হওয়া, live deployment, এবং বাস্তব ব্যবহারকারী-ভিত্তিক security test—এগুলো আলাদা প্রমাণ। একটিকে অন্যটির সমতুল্য বলা যাবে না।
- শতভাগ সম্পন্ন দাবি কেবল তখনই করা যাবে, যখন নির্ধারিত সব acceptance test সফল এবং তার প্রমাণ এখানে নথিভুক্ত থাকবে। বাস্তব নিরাপত্তায় শতভাগ নিশ্চয়তার দাবি করা হবে না।

## ১. নতুন সিস্টেমের মূল লক্ষ্য

প্রথম লক্ষ্য: সম্পূর্ণ MASTER WORLD VIP নিরাপদভাবে OWNER-এর নিয়ন্ত্রণে প্রতিষ্ঠা করা। OWNER-এর অনুমতি ছাড়া ADMIN বা MEMBER কোনো উচ্চতর অধিকার পাবে না।

## ২. কাজের নির্ধারিত ক্রম

### ধাপ A — OWNER Control
- OWNER-এর পরিচয় ও নির্দিষ্ট Auth user ID যাচাই।
- OWNER-এর সর্বোচ্চ অনুমোদিত প্রশাসনিক ক্ষমতা নির্ধারণ।
- OWNER ছাড়া অন্য কেউ OWNER role তৈরি/পরিবর্তন/দখল করতে পারবে না।
- OWNER-এর জরুরি recovery ও account protection যাচাই।
- প্রমাণ: database role mapping, live authorization test, audit log।

### ধাপ B — ADMIN Control
- ADMIN কেবল OWNER-অনুমোদিত permission পাবে।
- ADMIN নিজেকে OWNER করতে পারবে না এবং OWNER-সীমাবদ্ধ কাজ করতে পারবে না।
- অনুমতি দেওয়া, প্রত্যাহার, এবং পরিবর্তনের audit trail পরীক্ষা।
- প্রমাণ: positive ও negative permission test।

### ধাপ C — MEMBER Control
- MEMBER শুধু নিজের profile, dashboard, wallet/অনুমোদিত member features দেখতে ও ব্যবহার করতে পারবে।
- অন্য MEMBER-এর ব্যক্তিগত তথ্য বা অন্য role-এর dashboard/API-তে প্রবেশ নিষিদ্ধ।
- URL/API সরাসরি ব্যবহার করেও access bypass করা যাবে না।
- প্রমাণ: owner/admin/member ও cross-account test matrix।

### ধাপ D — Security
- Role Gate function-এর deployment status যাচাই।
- OWNER/ADMIN/MEMBER-এর বৈধ প্রবেশ এবং ভুল role/unauthorized request প্রত্যাখ্যান—দুই দিকের পরীক্ষা।
- Session, token, password recovery, email confirmation এবং logout আচরণ পরীক্ষা।
- Login কেবল সব আবশ্যিক security gate পাসের পর চালু করার অনুমোদন বিবেচনা করা হবে।
- কোনো নিরাপত্তা পরীক্ষা ব্যর্থ হলে Login release বন্ধ থাকবে।

### ধাপ E — System Control
- Backend ও Database access control।
- Cloudflare Workers-কে কেন্দ্রীয় integration hub হিসেবে উপযুক্তভাবে ব্যবহার; secret শুধু নিরাপদ secret store-এ।
- Automation, scheduled work, monitoring, error logging ও quota protection।
- backup/restore এবং incident recovery পরীক্ষা।
- বাস্তব সংযোগ ও production state আলাদাভাবে যাচাই।

### ধাপ F — Full Testing
- OWNER, ADMIN, MEMBER—তিনটি পৃথক account দিয়ে বাস্তব sign-in ও permission tests।
- অনুমোদিত কাজ সফল এবং অননুমোদিত কাজ প্রত্যাখ্যাত—দুই ফলই পরীক্ষা।
- API/RPC/Edge Function/Worker/database access পরীক্ষা।
- ব্যর্থতা, সংশোধন, পুনঃপরীক্ষা এবং run/commit/log links সংরক্ষণ।
- প্রতিটি acceptance criterion-এর পাশে PASS/FAIL/BLOCKED এবং প্রমাণ রাখতে হবে।

### ধাপ G — পুরনো কাজের তালিকা পরবর্তী পর্যায়ে
- A–F ধাপের সব আবশ্যিক acceptance test প্রমাণসহ পাস হওয়ার আগে পুরনো feature list নতুন সিস্টেমে import/migrate করা হবে না।
- তখনও ব্যবহারকারীর স্পষ্ট অনুমোদন ছাড়া কোনো পুরনো feature যুক্ত করা হবে না।

## ৩. বর্তমান যাচাইকৃত/রিপোর্টকৃত অবস্থা

### ৩.১ Auth account provisioning
- Workflow: **Provision MASTER WORLD VIP OWNER ADMIN MEMBER Auth Accounts**
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46704522144
- Job: 142846861961
- Source commit: `6a6d034291c803810542df3e5e3c25acd87aabb2`
- Run-এর ৯টি ধাপ সফল; log-এ OWNER|OK, ADMIN|OK, MEMBER|OK, PERMISSION_CHECK|PASS।
- এই ফল Auth account existence ও role mapping যাচাই করে; email confirmation, password credential, বাস্তব login, live Role Gate deployment বা পূর্ণ authorization প্রমাণ করে না।

### ৩.২ Read-only Auth Readiness Audit
- Workflow file: `.github/workflows/auth-readiness-audit.yml`
- Source commit: `b7c0d410ae4124f04382b59c657ee8ec00ce0f2c`
- Run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413
- Job log: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46706247413/job/142853067572
- Run ও Job সফল; audit ছিল read-only।
- Audit ফল:
  - OWNER: EMAIL_CONFIRMED, PASSWORD_CREDENTIAL_EXISTS, SIGNIN_RECORDED, ROLE_OK।
  - ADMIN: EMAIL_NOT_CONFIRMED, PASSWORD_NOT_SET, NO_SUCCESSFUL_SIGNIN_RECORDED, ROLE_OK।
  - MEMBER: EMAIL_NOT_CONFIRMED, PASSWORD_NOT_SET, NO_SUCCESSFUL_SIGNIN_RECORDED, ROLE_OK।
- এগুলো audit চালানোর সময়কার ফল; পরবর্তী পরিবর্তন হলে পুনরায় audit প্রয়োজন।
- Audit কোনো email পাঠায়নি, password reset করেনি, role পরিবর্তন করেনি, deployment করেনি।

### ৩.৩ Role Gate deployment audit
- Workflow file: `.github/workflows/role-gate-deployment-audit.yml`
- Source commit: `884282a737951889044b46bb16d030fca391533a`
- Workflow-টি Supabase Management API-তে GET-only audit করে; `NEW_SUPABASE_ACCESS_TOKEN` secret অনুপস্থিত হলে `NOT_CHECKED` জানায়।
- এই workflow-এর বাস্তব Run ফল এবং Role Gate-এর live deployment status এখনো প্রমাণিত নয়।
- Function deployed পাওয়া গেলেও live positive/negative authorization test আলাদাভাবে আবশ্যক।

## ৪. পরিবেশ ও পরিচিত তথ্য

- GitHub repository: https://github.com/rakib12301111-droid/master-world-vip
- Working branch: `clean-rebuild-master-world-vip`
- নতুন Supabase project ref: `arjgfuerunsxkonfkord` (MASTER-WORLD-VIP-NEW, ap-south-1)।
- OWNER account: `r94043908@gmail.com`
- ADMIN account: `rakib12301111@gmail.com`
- MEMBER account: `r01609066610@gmail.com`
- কোনো password, token, database URI বা secret এই ফাইলে রাখা যাবে না।

## ৫. বর্তমান Release Gate

**Login চালু করা যাবে না**, যতক্ষণ না:
1. ADMIN ও MEMBER-এর email confirmation এবং password setup account-owner নিয়ন্ত্রিত নিরাপদ পথে সম্পন্ন হয়।
2. Role Gate deployment যাচাই হয়।
3. তিন role-এর real sign-in test সম্পন্ন হয়।
4. সঠিক role-এর positive permission test এবং ভুল role/cross-account/unauthorized negative test পাস করে।
5. কোনো critical failure বাকি না থাকে এবং প্রমাণ এখানে যোগ হয়।

## ৬. পরবর্তী কাজ — একটিমাত্র পরবর্তী ফোকাস

প্রথমে Role Gate Deployment Audit workflow-এর বাস্তব Run পরীক্ষা করতে হবে:
- Workflow: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/.github/workflows/role-gate-deployment-audit.yml
- Repo → Actions → “MASTER WORLD VIP Role Gate Deployment Audit” → সর্বশেষ Run → job logs।
- `ROLE_GATE_STATUS=NOT_CHECKED` হলে GitHub repository Settings → Secrets and variables → Actions-এ `NEW_SUPABASE_ACCESS_TOKEN` secret নিরাপদে যোগ করতে হবে; token কখনো chat-এ পাঠানো যাবে না।
- `DEPLOYED` ফলও live authorization test-এর বিকল্প নয়।

## ৭. কাজের রেকর্ড টেমপ্লেট

প্রতিটি পরবর্তী কাজের জন্য লিখতে হবে:
- তারিখ:
- ধাপ:
- পরিবর্তিত ফাইল/কমিট:
- Workflow Run/Job:
- বাস্তব পরীক্ষা:
- ফল: PASS / FAIL / BLOCKED / NOT TESTED
- প্রমাণের লিংক:
- পরবর্তী একটিমাত্র পদক্ষেপ:

---
**শেষ নোট:** এই Handover নতুন সিস্টেমের বর্তমান ভিত্তি। প্রমাণ ছাড়া কোনো কাজকে সম্পন্ন, deployed, live বা 100% বলা যাবে না।


## ৮. সর্বশেষ Role Gate Audit অগ্রগতি (2026-12-01)
- Workflow source পুনরায় যাচাই করা হয়েছে: `.github/workflows/role-gate-deployment-audit.yml`।
- Workflow-টি read-only; `NEW_SUPABASE_ACCESS_TOKEN` না থাকলে `ROLE_GATE_STATUS=NOT_CHECKED` দেখাবে। Token থাকলে Supabase Management API থেকে Edge Function list পড়ে `role-gate` আছে কি না যাচাই করবে।
- নতুন audit trigger commit: `a9f9379a59452b75f9c09e4491b7bc16d5f7ee97` (workflow file-এ audit trigger করার জন্য comment-only update)।
- এই মুহূর্তে Actions run ID/job ID বা log পাওয়া যায়নি। GitHub connector-এর workflow-run list endpoint এই সেশনে অনুমোদিত হয়নি; বিকল্প browser inspection-ও শুরু করা যায়নি। তাই audit result **NOT VERIFIED** — DEPLOYED / NOT_FOUND / NOT_CHECKED কোনোটিই দাবি করা যাবে না।
- পরবর্তী যাচাই: GitHub → Actions → “MASTER WORLD VIP Role Gate Deployment Audit” → সর্বশেষ run → job log। সেখানকার `ROLE_GATE_STATUS=` এবং `REASON=` লাইন নথিভুক্ত করতে হবে।
- যদি `NOT_CHECKED` হয়, `NEW_SUPABASE_ACCESS_TOKEN` secret GitHub Settings → Secrets and variables → Actions-এ নিরাপদে যোগ করতে হবে। Token কখনো chat-এ পাঠানো যাবে না।
- Login এখনো বন্ধ থাকবে; deployment listing সফল হলেও বাস্তব positive/negative authorization tests না হওয়া পর্যন্ত release অনুমোদিত নয়।


## ৯. Role Gate Deployment Audit — বাস্তব Run ফলাফল (2026-12-01)
- Workflow: **MASTER WORLD VIP Role Gate Deployment Audit**
- Run ID: `46708098794`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46708098794
- Job: `inspect-role-gate`, Job ID: `142859736680`
- Run conclusion: SUCCESS; Job conclusion: SUCCESS।
- Source commit: `a9f9379a59452b75f9c09e4491b7bc16d5f7ee97`
- Job log-এ প্রকৃত ফল:
  - `ROLE_GATE_STATUS=NOT_CHECKED`
  - `REASON=NEW_SUPABASE_ACCESS_TOKEN secret is not configured.`
  - `No deployment or project change was attempted.`
- ব্যাখ্যা: GitHub Actions workflow সফলভাবে চলেছে, কিন্তু Supabase Access Token secret অনুপস্থিত থাকায় deployed Edge Function list পরীক্ষা করা হয়নি। সুতরাং Role Gate deployed কি না **এখনো অজানা**; SUCCESS মানে deployment PASS নয়।
- কোনো deployment, database/configuration পরিবর্তন বা login release হয়নি।
- পরবর্তী প্রয়োজনীয় কাজ: GitHub repository Settings → Secrets and variables → Actions-এ `NEW_SUPABASE_ACCESS_TOKEN` secret নিরাপদে যোগ করতে হবে; token chat-এ দেওয়া যাবে না। এরপর একই read-only audit workflow পুনরায় চালিয়ে `DEPLOYED` বা `NOT_FOUND` ফল নিতে হবে।
- এই ফলের পরেও OWNER/ADMIN/MEMBER বাস্তব login এবং positive/negative permission tests আলাদাভাবে আবশ্যক। Login বন্ধ থাকবে।


## ১০. দ্বিতীয় Role Gate Audit — Secret পুনরায় যাচাই (2026-12-01)
- User জানিয়েছেন `NEW_SUPABASE_ACCESS_TOKEN` Secret যোগ করা সম্পন্ন।
- নতুন read-only audit trigger commit: `5448363539e15bbb3261a1fc9fe07175f4f62981`
- Run ID: `46708640287`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46708640287
- Job ID: `142861688282`; job completed SUCCESS.
- কিন্তু Job log-এ `SUPABASE_ACCESS_TOKEN:` environment value ফাঁকা এবং ফল `ROLE_GATE_STATUS=NOT_CHECKED`; কারণ আবারও `NEW_SUPABASE_ACCESS_TOKEN secret is not configured.`
- তাই ব্যবহারকারীর Secret যোগ করার কাজ সম্পন্ন হওয়ার বক্তব্যকে অস্বীকার করা হচ্ছে না; তবে এই workflow-তে secretটি উপলব্ধ হয়নি। সম্ভাব্য কারণ: secret অন্য repository-তে যোগ হয়েছে, নামের অমিল/অতিরিক্ত whitespace, অথবা secretটি Repository Actions secret হিসেবে নয় অন্য scope-এ রাখা হয়েছে। এই audit দিয়ে সুনির্দিষ্ট কারণ নির্ধারণ করা যায়নি।
- পরবর্তী পদক্ষেপ: নিশ্চিত করতে হবে secretটি ঠিক এই repository `rakib12301111-droid/master-world-vip`-এর Settings → Secrets and variables → Actions → Repository secrets-এ আছে এবং নাম হুবহু `NEW_SUPABASE_ACCESS_TOKEN`; কোনো value chat-এ প্রকাশ নয়। তারপর audit পুনরায় চালাতে হবে।
- Role Gate deployed status এবং OWNER/ADMIN/MEMBER permission tests এখনো NOT VERIFIED। Login বন্ধ থাকবে। কোনো deployment/config change করা হয়নি।


## ১১. নতুন Supabase Project access diagnostic — 2026-12-03

- Target project: `arjgfuerunsxkonfkord` (শুধু নতুন Project)।
- GitHub Secret presence check: `NEW_SUPABASE_ACCESS_TOKEN` উপস্থিত — workflow log-এ নিশ্চিত; secret value কখনো print করা হয়নি।
- Workflow: **MASTER WORLD VIP Supabase Target Access Diagnostic (Read Only)**
- Workflow file: `.github/workflows/supabase-target-access-diagnostic.yml`
- Run ID: `47077328337`
- Run URL: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/47077328337
- Job ID: `144151860203`
- Source commit: `14ce99e3674e26bd8a6b55b158b129b13d23d4ae`
- Endpoint: `GET /v1/projects/arjgfuerunsxkonfkord`
- Result: **FAIL / BLOCKED — HTTP 403**। Token উপস্থিত, কিন্তু Management API target project details পড়তে অনুমতি দেয়নি। এই ফল token invalid/expired প্রমাণ করে না; permission বা Supabase account/project membership-এর বাধা হতে পারে।
- Supabase official PAT documentation: https://supabase.com/docs/guides/platform/personal-access-tokens — scoped PAT-এ এই `GET /v1/projects/{ref}` endpoint-এর জন্য target project-এর **Project Settings → Read** permission দরকার। Scoped PAT feature সবার account-এ এখনো নাও থাকতে পারে; token creation screen-এ permission বাছাই না দেখালে feature account-এ চালু নেই।
- নিরাপদ পরবর্তী পদক্ষেপ: token তৈরির সময় scoped permission বাছাইয়ের সুবিধা থাকলে শুধু target new project-এ **Project Settings: Read** নিশ্চিত করতে হবে; অন্য কোনো Write permission, SQL snippets বা Organization settings permission যোগ করা যাবে না। এরপর GitHub-এর একই `NEW_SUPABASE_ACCESS_TOKEN` secret-এ নতুন scoped token value সংরক্ষণ করে read-only diagnostic পুনরায় চালাতে হবে। Token value chat-এ দেওয়া যাবে না। যদি scoped token option না থাকে, account-level access/role যাচাই ছাড়া নতুন token তৈরি বা Production change করা হবে না।
- পুরোনো project `lztbbrzeuyjkuiyzrsxp` এবং তার token/secret এই diagnostic-এর অংশ নয়। নতুন project-এ কোনো database, Auth, Edge Function বা migration পরিবর্তন হয়নি।
- Login release বন্ধ থাকবে। Production migration চালানো হয়নি; backup/restore, dry-run এবং explicit approval gates অপরিবর্তিত।


## ১২. সম্পূর্ণ GitHub Actions রান অডিট — 2026-12-03

- Branch: clean-rebuild-master-world-vip
- GitHub Actions API-তে ৪টি পৃষ্ঠা পরীক্ষা করা হয়েছে; মোট 301টি run (প্রথম 100 + পরের 100 + পরের 100 + শেষ 1)।
- এই তালিকায় 90টি failure conclusion আছে; এগুলোর অনেকগুলো পুরোনো commit-এর পুনরাবৃত্ত/আগের ব্যর্থতা। এগুলোকে বর্তমান কোডের 90টি আলাদা ত্রুটি বলা যাবে না।
- প্রতিটি workflow-এর সর্বশেষ run অনুযায়ী 18টি workflow দেখা গেছে; অধিকাংশ সর্বশেষ run SUCCESS। সাম্প্রতিক গুরুত্বপূর্ণ PASS:
  - Auth Readiness Audit: run 46932667530 SUCCESS।
  - Auth Security Source Checks: run 46930806089 SUCCESS।
  - Auth Release Guard Tests: run 46930616927 SUCCESS।
  - New Supabase Migration Preview and Approved Apply: run 46879124626 SUCCESS (এটি run conclusion; production migration apply হয়েছে—এমন প্রমাণ নয়)।
  - Production Readiness Diagnostic: run 46879124616 SUCCESS (read-only)।
  - Customer Order Worker Wallet Disposable PostgreSQL Tests: run 46626670831 SUCCESS; আগের run 46625706429-এ active lease duplicate claim test FAIL হয়েছিল, পরে নতুন run PASS হয়েছে।
  - Encrypted Backup and Restore Test: run 46594955278 SUCCESS।
- সর্বশেষ run-এ এখনও ব্যর্থ/অবরুদ্ধ workflow:
  1. Target Access Diagnostic — run 47077328337: NEW_SUPABASE_ACCESS_TOKEN উপস্থিত; target project GET endpoint HTTP 403।
  2. Deploy Role Gate — run 46934918483: নতুন PAT দিয়ে API key retrieval সফল; Auth config GET/পরবর্তী update ধাপে HTTP 403। একই workflow-এর আগের run-এ API key retrieval HTTP 401-ও হয়েছিল। এটি token-এ target project-এর প্রয়োজনীয় Project Settings permission না থাকা/অ্যাকাউন্ট role সীমাবদ্ধতার সঙ্গে সামঞ্জস্যপূর্ণ।
  3. Configure New App Auth Origin and Public Key — run 46932721584: HTTP 401; পরবর্তী deploy workflow run-এ নতুন PAT দিয়ে API key retrieval সফল হলেও Auth config ধাপে 403। পুরোনো ব্যর্থতা এখনকার credential অবস্থার সম্পূর্ণ চিত্র নয়।
  4. Provision OWNER/ADMIN/MEMBER — run 46930584761: NEW_APP_AUTH_REDIRECT_URL secret অনুপস্থিত; workflow নিরাপত্তার কারণে invite পাঠায়নি।
  5. Apply Approved New Supabase Migrations — run 46595198873: exact owner approval marker পাওয়া যায়নি; apply gate প্রত্যাখ্যান করেছে। পরবর্তী preview workflow-এ dry-run/temporary database checks সফল হলেও apply step-এ migration file list পুনরায় মেলেনি। কোনো Production migration apply হয়েছে—এমন প্রমাণ নেই।
  6. Verify OWNER/ADMIN/MEMBER Gmail Role Mapping — run 46533813954: live Auth user/role read check ব্যর্থ; পরবর্তী Auth readiness audit run সফল হলেও Gmail mapping-এর পূর্ণ live verification আলাদা।
- Auth Security Source Checks-এর পুরোনো failure run 46930648703-এ source test regex পুরোনো CORS expression প্রত্যাশা করেছিল; পরবর্তী run 46930806089 SUCCESS হয়েছে। তাই এই failure-কে বর্তমান unresolved defect হিসেবে গণ্য করা হচ্ছে না।
- Migration apply workflow, provision workflow, এবং Role Gate deploy workflow অন্ধভাবে re-run করা হবে না: প্রয়োজনীয় secret/permission/approval/target state না বদলালে একই ব্যর্থতা পুনরাবৃত্ত হবে; migration apply-তে নিরাপত্তা gate এড়িয়ে যাওয়া যাবে না।
- পরবর্তী নিরাপদ কাজ:
  1. Supabase token-এর target project scope-এ Project Settings: Read-write আছে কি না যাচাই (Role Gate deploy-এর Auth config read/update-এর জন্য); token creation UI-তে scoped permissions না থাকলে অনুমান করে token scope বানানো যাবে না।
  2. Workflow-এ NEW_APP_AUTH_REDIRECT_URL secret অনুপস্থিত থাকলে role provisioning পুনরায় চালানো যাবে না; invite link-এর redirect destination আগে নির্ধারিত ও নিরাপদে GitHub secret-এ সংরক্ষিত হতে হবে।
  3. Production migration apply gate বন্ধ থাকবে যতক্ষণ না backup/restore, dry-run এবং নির্দিষ্ট explicit approval সব প্রমাণসহ ঠিক থাকে।
- কোনো run-এর failure history মুছে ফেলা বা জোর করে green করা হয়নি। বর্তমান failure-এর কারণ ঠিক না করে rerun করা হয়নি।
