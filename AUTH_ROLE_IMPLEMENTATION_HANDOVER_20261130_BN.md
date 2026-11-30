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
