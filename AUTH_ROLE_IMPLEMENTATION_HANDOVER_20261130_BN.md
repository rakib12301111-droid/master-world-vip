# MASTER WORLD VIP — Auth/RBAC implementation addendum
**তারিখ:** ৩০ নভেম্বর ২০২৬  
**Target branch:** `clean-rebuild-master-world-vip`  
**Target Supabase project:** `arjgfuerunsxkonfkord`  
**পুরোনো Production:** `lztbbrzeuyjkuiyzrsxp` — অপরিবর্তিত রাখতে হবে।

## এই আপডেটে GitHub-এ যা যোগ/পরিবর্তন হয়েছে

- `supabase/migrations/20261130120000_secure_role_auth_foundation.sql` — Auth user-এর private role mapping এবং profile RLS-এর migration source। **শুধু source; কোনো database-এ apply হয়নি।**
- `supabase/functions/role-gate/index.ts` — JWT যাচাইয়ের পর service-role backend দিয়ে role lookup করে; role mapping browser-এ প্রকাশ করে না। CORS শুধু GitHub Pages origin-এ সীমাবদ্ধ।
- `supabase/config.toml` — role-gate-এর JWT verification চালু।
- `app/shared/config.js` — নতুন Supabase URL; anon key খালি এবং `authReleaseEnabled=false`। Browser-এ service-role key বা DB password রাখা হয়নি।
- `app/shared/auth.js` — password sign-in-এর পর role-gate check; mismatch হলে সঙ্গে সঙ্গে sign-out।
- `app/shared/password-recovery.js` — Supabase reset email request ও password-update redirect-এর source।
- `app/shared/password-update.js` এবং `app/auth/password-update.html` — recovery session দিয়ে নতুন password সেট করার source; কমপক্ষে ১২ অক্ষরের password চায়।
- OWNER/ADMIN/MEMBER login page-গুলো role-aware script-এ যুক্ত; তিনটি submit button-ই disabled রাখা হয়েছে।
- Password Recovery ও Password Update submit button-ও disabled।
- `tests/auth-security-source-check.mjs` এবং `.github/workflows/auth-security-source-check.yml` — source-level static checks।

## যা এখনো সম্পন্ন নয়

1. Supabase Connector-এর project permission এখনো Permission Denied ছিল; এই GitHub update সেটি বদলায় না।
2. Migration source review/validation শেষ করে নতুন project-এ প্রয়োগ করা হয়নি।
3. Supabase Auth user তৈরি/নিশ্চিত করা হয়নি; তিনটি email-এর Auth UUID এখনো যাচাই করা হয়নি।
4. OWNER/ADMIN/MEMBER role row trusted operator দ্বারা assign করা হয়নি।
5. Edge Function deploy হয়নি।
6. Supabase Auth redirect allow-list এবং email provider configuration বাস্তব project-এ যাচাই হয়নি।
7. Reset email, login, role isolation, cross-account denial ও expired/reused recovery link-এর live test হয়নি।
8. GitHub Actions static source check PASS: Run `46420995804`, Job `141855813903`, commit `0c07b964b29c92fd90ba48ec14c0724b7fb0f7d9`; সব ধাপ `success`। প্রথম Run `46420906497`-এ test assertion-এর false positive ছিল; assertion সংশোধনের পর দ্বিতীয় Run PASS হয়েছে।
9. Supabase CLI config validation PASS: Run `46420831059`, Job `141855255637`; `supabase config validate` সফল। এটি config validation মাত্র, remote database connection নয়।

## Release gate

- `app/shared/config.js`-এ `authReleaseEnabled=false` থাকবে।
- Login, recovery ও password update disabled থাকবে যতক্ষণ না নতুন project-এ migration, function deploy, Auth config এবং সব role tests সফল হয়।
- OWNER/ADMIN/MEMBER-এর আলাদা Auth UUID ও role mapping যাচাই ছাড়া role seed করা যাবে না।
- Role tests: সঠিক role allow; অন্য role deny; user_roles client access deny; self-promotion deny; cross-account profile access deny; password recovery valid/expired/reused token tests।
- ৩/৩ positive login এবং সব negative permission tests PASS হওয়ার পরই পৃথক release approval নিয়ে login enable করা যাবে।
- কোনো Production migration, destructive SQL, পুরোনো project পরিবর্তন বা secret rotation এই update-এ করা হয়নি।

## Next action
Supabase Connector নতুন project-এ reconnect/permission পাওয়ার পর প্রথমে project read-back এবং remote PostgreSQL version যাচাই; এরপর migration review ও disposable validation। GitHub Actions static check-ও PASS হতে হবে। তারপরই নতুন project-এ migration/function deploy ও live Auth tests-এর পরবর্তী ধাপ।


## ৩০ নভেম্বর ২০২৬ — CI ফলাফল সংযোজন

- Auth source checks: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46420995804 — PASS; Job ID `141855813903`।
- Supabase config validation: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46420831059 — PASS; Job ID `141855255637`।
- Auth source check কেবল source/config/static safety assertions চালায়। এটি Supabase-এ login, reset email, database migration বা live RLS test করে না।
- প্রথম Auth source-check Run `46420906497` একটি অতিরিক্ত কঠোর test assertion-এর কারণে ব্যর্থ হয়েছিল; assertion-টি ঠিক করে পরবর্তী Run PASS করা হয়েছে।


## Previous GitHub Actions run audit — ৩০ নভেম্বর ২০২৬

GitHub API-তে branch `clean-rebuild-master-world-vip`-এর সাম্প্রতিক সব ৪টি workflow run পরীক্ষা করা হয়েছে:

| Run ID | Workflow | ফলাফল | ব্যাখ্যা |
|---|---|---|---|
| `46420995804` | Auth Security Source Checks | PASS | সংশোধিত test-এর পর সব ধাপ সফল। |
| `46420906497` | Auth Security Source Checks | FAILED (পুরোনো) | Test-এর `doesNotMatch(/service_role|serviceRole/i)` assertion config ফাইলে নিরাপত্তা-সতর্কতার comment-এ থাকা শব্দটিকেও ভুলভাবে secret exposure ধরে নিয়েছিল। বাস্তবে কোনো secret value ছিল না; test assertion false positive ছিল। |
| `46420831059` | Supabase Config Validation | PASS | Supabase CLI config validation সফল। |
| `46411841212` | Supabase Config Validation | PASS | Supabase CLI config validation সফল। |

Failed run-এর log সরাসরি পর্যালোচনা করা হয়েছে। Test assertion-টি পরে এমনভাবে সংশোধন করা হয়েছে যাতে শুধু service-role assignment pattern খোঁজে; সংশোধিত commit `0c07b964b29c92fd90ba48ec14c0724b7fb0f7d9`-এ পরবর্তী run `46420995804` PASS করেছে। পুরোনো FAILED run GitHub history-তে থাকবে; এটি মুছে ফেলা হয়নি এবং প্রয়োজনও নেই।

**Audit result:** এই branch-এর সাম্প্রতিক ৪টি run-এর মধ্যে ১টি পুরোনো FAILED (test false positive), ৩টি PASS। বর্তমানে তালিকাভুক্ত কোনো run in-progress বা unresolved failure নেই। এই তালিকা Actions API-তে ফেরত আসা সাম্প্রতিক ৪টি run-এর জন্য; সব ঐতিহাসিক run-এর পূর্ণাঙ্গ audit নয়।


## ৩০ নভেম্বর ২০২৬ — Expanded Auth/RBAC source safety checks

- Test file updated: `tests/auth-security-source-check.mjs`.
- New assertions cover: role enum সীমা OWNER/ADMIN/MEMBER; user_roles RLS + FORCE RLS; anon/authenticated client privileges revoked; user_roles-এ client policy অনুপস্থিত; profiles owner-only read/update predicate; auth.users foreign-key relation; role-gate JWT validation-এর পরেই authenticated user-এর own role lookup; fixed CORS origin; no-store response; browser config-এ privileged key না থাকা; release flag false; login/recovery/update controls disabled.
- Successful run: **46423797663** — https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46423797663
- Job: `141865462478`; all steps completed successfully.
- Commit: `5f44c39a5e00b4e189ffdc4334bb1a90cf102c37`.
- During test authoring, three intermediate runs failed because of test-file syntax/assertion mistakes (runs `46423606499`, `46423647028`, `46423706334`) and one intermediate run failed on escaped template literal syntax (`46423749580`). These were in the test harness only; no Supabase database or production data was changed. The final corrected test run above passed.
- **Scope limitation:** this is expanded static source validation only. It does not prove migration execution, deployed Edge Function, Auth account provisioning, live sign-in/password recovery, or runtime RLS/role isolation.
- The three login pages and recovery controls remain disabled. Do not enable them from this CI result alone.


## Fresh business-module boundary — ৩০ নভেম্বর ২০২৬

- Legacy source audit file: `LEGACY_MODULE_SOURCE_AUDIT_20261130_BN.md`.
- Customer Quote and Admin Auto Work legacy sources both rely on `public.app_user_roles` and lowercase legacy roles. They are explicitly blocked from direct import.
- Fresh role source of truth remains `public.user_roles` with `OWNER`, `ADMIN`, `MEMBER`; do not create a parallel legacy role table or compatibility shim.
- Auth live tests remain blocked until fresh Supabase connector access and approved isolated validation are available. Login/recovery controls remain disabled.


## ৩০ নভেম্বর ২০২৬ — OWNER/ADMIN/MEMBER Gmail mapping

তিনটি role login page-এ user-provided Gmail mapping যাচাই করা হয়েছে:

- OWNER: `r94043908@gmail.com` — `app/owner/index.html`
- ADMIN: `rakib12301111@gmail.com` — `app/admin/index.html`
- MEMBER: `r01609066610@gmail.com` — `app/member/index.html`

প্রতিটি page-এ email input-এর value সঠিক এবং role binding যথাক্রমে OWNER/ADMIN/MEMBER। Login submit এখনো disabled; এটি ইচ্ছাকৃত release gate। Password কোনো HTML/JS ফাইলে রাখা হয়নি।

সতর্কতা: এই login page-গুলো GitHub Pages-এ প্রকাশ্য static file; তাই Gmail ঠিকানাগুলো page source-এ দেখা যেতে পারে। এগুলো password বা authentication secret নয়। Auth user অস্তিত্ব, email confirmation, Auth UUID, Supabase role mapping, login বা permission সফল হয়েছে—এমন দাবি করা হচ্ছে না। সেগুলো নতুন Supabase project-এ আলাদা live verification-এর অপেক্ষায়।

Static validation: Auth Security Source Checks Run `46424407251` — SUCCESS, commit `f5563c77870b54e646f478aefc0d0be20cf0dae8`; এই run-এ তিনটি page-এর email-to-role mapping এবং login disabled থাকার assertion-ও পরীক্ষা হয়েছে।


## ৩০ নভেম্বর ২০২৬ — বাস্তব Supabase Auth provision ও role test অগ্রগতি

ব্যবহারকারীর নির্দেশ: OWNER/ADMIN/MEMBER তিনটি Gmail দিয়ে নতুন Supabase Auth account, trusted role assignment, login ও permission tests সম্পন্ন করতে হবে; এই কাজের আগে legacy website structure import করা যাবে না।

### বর্তমান অবস্থা — BLOCKED (connector authorization)

- Target project ref: `arjgfuerunsxkonfkord`।
- Supabase MCP read-only `get_project` পরীক্ষা উভয় উপলব্ধ connector link-এ Permission Denied দিয়েছে: `link_6b0aba2110148191b970ff0437b3cb0d` এবং `link_6b0d43cd65cc8191af49b00f6728d748`।
- তাই project status/health, Auth users, migration history, database schema বা Edge Functions live read-back করা যায়নি। এটি project অনুপস্থিত—এমন প্রমাণ নয়; এটি connector access/authorization blocker।
- বর্তমান toolset-এ Auth Admin invite/create-user endpoint নেই; এবং GitHub connector Secrets API-ও সমর্থন করে না। ফলে নিরাপদ service-role secret বা Auth user credentials ব্যবহার করে account create করা সম্ভব হয়নি।

### কোনো live change করা হয়নি

- নতুন Supabase-এ migration apply করা হয়নি।
- OWNER/ADMIN/MEMBER Auth account তৈরি বা email invite পাঠানো হয়নি।
- `public.user_roles`-এ role assignment/seed করা হয়নি।
- `role-gate` Edge Function deploy করা হয়নি।
- Login/recovery/password-update controls disabled এবং `authReleaseEnabled=false` রাখা হয়েছে।
- পুরোনো Production project `lztbbrzeuyjkuiyzrsxp`-এ কোনো পরিবর্তন করা হয়নি।
- Legacy website structure import/merge করা হয়নি।

### Verified source-only status

- Gmail mapping source pages-এ আছে: OWNER `r94043908@gmail.com`, ADMIN `rakib12301111@gmail.com`, MEMBER `r01609066610@gmail.com`।
- Auth Security Source Checks run `46424407251` PASS ছিল commit `f5563c77870b54e646f478aefc0d0be20cf0dae8`-এ; এটি static source test, live Auth test নয়।
- Handover mapping update commit: `d583c64e8709e451d3c78484dc49aff376b8f5fd`।

### Required next step to unblock

Supabase Dashboard/ChatGPT Supabase connector-এ সেই account reconnect/authorize করতে হবে যার access নতুন project `arjgfuerunsxkonfkord`-এ Owner/Admin-level project permissions দেয়। Reconnect-এর পর প্রথমে read-only `get_project`, migration list, tables এবং existing Auth/Edge Function state যাচাই করতে হবে। Project identity নিশ্চিত না করে কোনো write operation নয়। এরপর migration review, isolated role setup, Auth user invitations, UUID-to-role mapping, role-gate deploy, এবং positive + negative live tests ধারাবাহিকভাবে করতে হবে।

**Release gate remains CLOSED.** সব live tests ও read-back evidence PASS না হওয়া পর্যন্ত তিনটি login button disabled থাকবে এবং পুরোনো website structure যুক্ত করা যাবে না।


## ৩০ নভেম্বর ২০২৬ — Supabase connector permission root-cause investigation (latest)

দুইটি উপলব্ধ Supabase connector link-এ পুনরায় read-only account/project discovery চালানো হয়েছে:

| Connector | list_organizations | list_projects | get_project(target ref) |
|---|---|---|---|
| Primary — `link_6b0aba2110148191b970ff0437b3cb0d` | শুধু `MASTER-WORLD-VIP-STAGING` (org ID `ptylctclxanruaabqahi`) | `projects: []` | `MCP error -32600: You do not have permission to perform this action` |
| MASTER WORLD VIP — `link_6b0d43cd65cc8191af49b00f6728d748` | শুধু `MASTER-WORLD-VIP-STAGING` (org ID `ptylctclxanruaabqahi`) | `projects: []` | একই Permission Denied |

### তদন্তের সিদ্ধান্ত

- দুই connector-ই একই একমাত্র organization `MASTER-WORLD-VIP-STAGING` দেখাচ্ছে; target project `arjgfuerunsxkonfkord`-এর organization/অ্যাক্সেস কোনো connector থেকেই দৃশ্যমান নয়।
- তাই বর্তমান প্রমাণে সবচেয়ে সম্ভাব্য root cause হলো ChatGPT-তে সংযুক্ত Supabase OAuth/account context target project-এর owning organization-এ অনুমোদিত নয়, অথবা OAuth authorization-এ ভুল organization/account বেছে নেওয়া হয়েছে। Target project অন্য Supabase account/organization-এ থাকলেও একই লক্ষণ হতে পারে।
- শুধু project ref ভুল বা project deleted—এমন সিদ্ধান্ত নেওয়ার মতো প্রমাণ নেই। Permission Denied এবং empty project list-কে project missing বলে ব্যাখ্যা করা যাবে না।
- Supabase Access Control অনুযায়ী project content/database access-এর জন্য অন্তত Developer role প্রয়োজন; পূর্ণ admin/configuration কাজের জন্য Owner বা Administrator access প্রয়োজন। Team/Enterprise-এ project-scoped role-ও প্রযোজ্য হতে পারে। Official docs: https://supabase.com/docs/guides/platform/access-control । MCP OAuth flow-তে sign-in করে target project থাকা organization নির্বাচন ও connector access approve করতে হয়: https://supabase.com/docs/guides/ai-tools/mcp ।

### নিরাপদ unblock নির্দেশনা

1. Supabase Dashboard-এ নিশ্চিত করতে হবে যে project ref `arjgfuerunsxkonfkord` সঠিক এবং কোন organization-এর অধীনে আছে।
2. ChatGPT Settings → Connectors/Apps → Supabase connection-এ Reconnect/Sign in (যে UI label দেখা যায়) করে **সেই একই Supabase account** দিয়ে login করতে হবে, যেটি target project দেখতে পারে। OAuth organization selection এলে target project-এর owning organization নির্বাচন করে অনুমতি দিতে হবে।
3. Dashboard-এ ওই account-এর project access অন্তত Developer; migration/function/Auth configuration করার জন্য Owner বা Administrator হওয়া উচিত। অন্য account project-এর মালিক হলে সেটি দিয়ে reconnect করতে হবে, অথবা project-owning organization-এর Owner/Admin-কে সঠিক account-এ প্রয়োজনীয় access দিতে হবে।
4. Reconnect-এর পর ChatGPT-তে read-only verification: `list_organizations`-এ owning organization দেখা, `list_projects`-এ target project দেখা, এবং `get_project`-এ project details পাওয়া—এই তিনটি PASS না হওয়া পর্যন্ত কোনো database/Auth write নয়।

### Status

এই investigation-এ কোনো OAuth grant নিজে থেকে পরিবর্তন, organization membership edit, migration, Auth account creation, Edge Function deploy বা Production change করা হয়নি। OAuth browser sign-in/consent এবং organization membership-এর সিদ্ধান্ত account owner-এর হাতে; বর্তমান connector permission দিয়ে ChatGPT থেকে সেটি bypass বা নিজে সম্পন্ন করা সম্ভব নয়। Release gate CLOSED; legacy import বন্ধ থাকবে।


## ৩০ নভেম্বর ২০২৬ — তিনটি role setup ফাইল clean-rebuild branch-এ যুক্ত

নিচের তিনটি আলাদা OWNER/ADMIN/MEMBER setup document clean-rebuild-master-world-vip branch-এ তৈরি ও read-back করে যাচাই করা হয়েছে:

- OWNER_LOGIN_SETUP_BN.md — commit 6d0a96e85ecc9347cd84becd1b20f56a08ee6485
- ADMIN_LOGIN_SETUP_BN.md — commit a47d0dc8083023d8df86eddba8490f27b13beafb
- MEMBER_LOGIN_SETUP_BN.md — commit ce747efc51903fc505bcae64e3bc724140bf42f7

প্রতিটি ফাইলের GitHub branch path থেকে content পুনরায় fetch করে পাওয়া গেছে। এগুলো role-specific design/security/acceptance documentation; এগুলো নিজে executable login implementation নয় এবং Supabase Auth account, role assignment, migration বা live permission test সম্পন্ন করে না। Release gate আগের মতো CLOSED; login controls disabled থাকবে। পুরোনো Production অপরিবর্তিত।
