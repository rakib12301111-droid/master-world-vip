# MASTER WORLD VIP — ৩ ডিসেম্বর ২০২৬ Auth/Login Verification Update

**Repository:** `rakib12301111-droid/master-world-vip`  
**Branch:** `clean-rebuild-master-world-vip`  
**Target Supabase project:** `arjgfuerunsxkonfkord` (`MASTER-WORLD-VIP-NEW`)  
**New app origin:** `https://master-world-vip-new.vercel.app`

## সরাসরি যাচাইকৃত সফল কাজ

1. **Role Gate Edge Function deployment — সফল**
   - Workflow Run #6, ID: `46930617017`
   - Job: `deploy-role-gate`
   - Package, deploy এবং read-only deployment listing ধাপ সফল।
   - এটি deployment প্রমাণ; positive/negative live authorization test বা login release প্রমাণ নয়।

2. **OWNER/ADMIN/MEMBER database role mapping — সফল**
   - Workflow Run #13, ID: `46929946760`
   - OWNER: `OK`; ADMIN: `OK`; MEMBER: `OK`
   - `PERMISSION_CHECK|PASS`
   - একই Run-এর read-only Auth audit:
     - OWNER: email confirmed, password credential exists, successful sign-in recorded.
     - ADMIN: email not confirmed, password not set, no successful sign-in recorded.
     - MEMBER: email not confirmed, password not set, no successful sign-in recorded.
   - অতএব তিনটি role mapping ঠিক আছে, কিন্তু তিনটি account-এর interactive login সফল—এমন দাবি করা যাবে না।

3. **Referral disposable SQL tests — সফল**
   - Workflow Run #4, ID: `46879124556`
   - কেবল ephemeral PostgreSQL 17 service-এ পরীক্ষা হয়েছে।
   - এটি production Supabase referral function বা live wallet transaction পরীক্ষা নয়।

4. **Auth source security checks — সফল**
   - Workflow Run #150, ID: `46930806089`
   - এটি source-level checks; live Auth configuration বা sign-in proof নয়।

5. **Read-only database health check — সফল**
   - Workflow Run #11, ID: `47051167425`
   - এটি login verification নয়।

## বর্তমান বাধা — বাস্তব Run/log দ্বারা নিশ্চিত

### A. Supabase Auth Config API permission

- Role Gate deployment workflow Run #10, ID: `46934918483`, failed.
- Job ID: `143713767480`.
- NEW Management API token দিয়ে API Keys endpoint থেকে publishable key পড়া সফল হয়েছিল।
- একই token দিয়ে `GET /v1/projects/arjgfuerunsxkonfkord/config/auth` অনুরোধে HTTP 403 এসেছে।
- ফলে Auth config PATCH, Role Gate allowed-origin secret update এবং public client config commit—পরবর্তী ধাপগুলো চালানো হয়নি।
- প্রয়োজন: project-scoped Management API token-এ Auth configuration read/write এবং project settings read/write permission; API Keys ও API Key Secrets read-only permission বজায় থাকবে। Token value কখনো repository বা handover-এ লেখা যাবে না।

### B. Role account provisioning redirect secret

- Provision workflow Run #14, ID: `46930584761`, failed at input validation.
- নির্দিষ্ট কারণ: GitHub Actions secret `NEW_APP_AUTH_REDIRECT_URL` অনুপস্থিত ছিল।
- নিরাপদ HTTPS app route না থাকায় workflow ইচ্ছাকৃতভাবে invitation বা role change-এর ধাপে যায়নি।
- প্রস্তাবিত existing password setup route: `https://master-world-vip-new.vercel.app/app/auth/password-update.html`; secret সেট করার আগে route-টি deployed ও invitation flow-এর জন্য সঠিক—এটি যাচাই করতে হবে।

### C. Login release gate

- `app/shared/config.js`-এ `authReleaseEnabled` false না বদলানো পর্যন্ত OWNER/ADMIN/MEMBER login disabled থাকে।
- Auth client code password sign-in-এর পর `role-gate` Edge Function থেকে exact role এবং user ID মিলিয়ে দেখে; mismatch হলে sign-out করে।
- Login release flag চালু করা যাবে না যতক্ষণ Auth Site URL/redirect configuration, invitation acceptance, password setup, positive এবং negative role-gate tests, এবং বাস্তব তিন-role sign-in tests সফল না হয়।

## নিরাপত্তা ও কাজের সীমা

- এই যাচাইয়ে কোনো Production migration, database schema write, wallet/payment operation, public login release বা destructive change করা হয়নি।
- Supabase connector-এর বর্তমান সংযুক্ত account থেকে target project read access পাওয়া যায়নি; project listing খালি এবং direct project read permission denied। GitHub Actions logs-ই Auth failure-এর প্রমাণ হিসেবে ব্যবহৃত হয়েছে।
- পুরোনো Run #10 পুনরায় চালানো হয়নি; একই permission blocker থাকায় অন্ধ retry এড়ানো হয়েছে।

## পরবর্তী সুনির্দিষ্ট কাজ

1. `NEW_SUPABASE_ACCESS_TOKEN`-এর জন্য প্রয়োজনীয় Auth Config ও Project Settings permissions-সহ PAT তৈরি করে GitHub Secret আপডেট।
2. `NEW_APP_AUTH_REDIRECT_URL`-এ যাচাইকৃত password-update route সংরক্ষণ।
3. নতুন workflow run-এ Auth Config GET/PATCH, redirect allow-list, Role Gate allowed-origin secret এবং public config commit যাচাই।
4. OWNER, ADMIN, MEMBER—তিনজনের invitation acceptance/email confirmation/password setup সম্পন্ন করে positive ও negative role-gate tests এবং বাস্তব login tests চালানো।
5. সব পরীক্ষা PASS হওয়ার পরই আলাদা release approval নিয়ে `authReleaseEnabled` চালু করা।

**বর্তমান সিদ্ধান্ত:** Role mappings, Role Gate deployment এবং disposable referral tests সফল; পূর্ণ Auth configuration, তিন-role interactive login এবং production referral verification এখনো অসম্পূর্ণ। Login এখনো disabled থাকবে।
