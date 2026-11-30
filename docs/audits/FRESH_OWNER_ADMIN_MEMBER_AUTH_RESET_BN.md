# MASTER WORLD VIP — OWNER / ADMIN / MEMBER Login Reset (Staging)

**তারিখ:** ৩০ নভেম্বর ২০২৬  
**কাজের একমাত্র scope:** OWNER, ADMIN ও MEMBER—এই তিনটি আলাদা account-এর sign-in, role mapping, session ও password recovery সম্পূর্ণ করা।

## সিদ্ধান্ত
- নতুন কাজ আলাদা branch `fresh-owner-admin-member-auth`-এ হবে।
- প্রথমে Staging project `awatzrapqrteybgspqlq`-এ কাজ হবে।
- Production project `lztbbrzeuyjkuiyzrsxp` অপরিবর্তিত থাকবে।
- Automatic Work, Customer Order, Worker, Wallet/earning ও অন্যান্য feature আপাতত scope-এর বাইরে; এগুলো delete বা disable করা হচ্ছে না।
- Production migration, live account deletion, password reset বা data overwrite করা হবে না।

## নতুন শুরুর জন্য স্থায়ী নিয়ম
1. OWNER, ADMIN, MEMBER-এর email ↔ Auth UID ↔ profile ↔ role mapping authoritative source থেকে যাচাই না করে কোনো hardcoded mapping ব্যবহার করা যাবে না।
2. Password, access token, OTP বা secret কখনো chat, commit বা workflow log-এ লেখা যাবে না।
3. আগে account inventory ও role/profile audit; তারপর প্রতিটি account-এর আলাদা login test; শেষে app UI-তে role-isolation test।
4. পুরোনো failed workflow বারবার rerun করা হবে না। নতুন পরীক্ষার আগে failure-এর কারণ নির্ণয় করতে হবে।
5. Auth account delete/recreate করার আগে সংশ্লিষ্ট account-এর metadata ও সম্পর্কিত role/profile record সংরক্ষণ এবং Staging target নিশ্চিত করা বাধ্যতামূলক।
6. Production-এর কোনো পরিবর্তন এই কাজের অংশ নয়।

## প্রাথমিক যাচাইকৃত তথ্য
- GitHub repository: `rakib12301111-droid/master-world-vip`
- Default branch: `main`
- নতুন কাজের branch: `fresh-owner-admin-member-auth` (তৈরি হয়েছে)।
- পূর্বের নতুন login workflow: `.github/workflows/fresh-independent-staging-login-tests.yml`
- পূর্বের workflow run: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46372192725
- ওই run-এ OWNER, ADMIN ও MEMBER—তিনটি login job-ই HTTP 400-এ ব্যর্থ হয়েছিল। এটি account identity, password, confirmation বা Auth server-এর সুনির্দিষ্ট কারণ প্রমাণ করে না।
- বর্তমান workflow-এ role/email/UID hardcode করা আছে। authoritative account inventory দিয়ে মিলিয়ে না দেখা পর্যন্ত ওই mapping নির্ভরযোগ্য ধরে নেওয়া যাবে না।

## কাজের ক্রম
1. Staging Auth account inventory: OWNER, ADMIN, MEMBER-এর সঠিক email ও UID নির্ধারণ।
2. Auth user, profiles, role mapping এবং login-related RPC/schema read-only audit।
3. প্রয়োজন হলে শুধু Staging-এ account repair/recreate—আগে metadata সংরক্ষণ করে।
4. তিনটি পৃথক password login test এবং email confirmation check।
5. OWNER/ADMIN/MEMBER UI access ও role-isolation test।
6. Password recovery flow end-to-end test।
7. বাস্তব evidence, run links ও remaining blockers-সহ handover update।

## বর্তমান অবস্থা
**শুরু হয়েছে; login এখনো সম্পন্ন হয়নি।** Branch তৈরি হয়েছে। Staging account inventory ও Supabase Auth access এখনো যাচাই বাকি। Production অক্ষত।
