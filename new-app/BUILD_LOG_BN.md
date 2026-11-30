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
