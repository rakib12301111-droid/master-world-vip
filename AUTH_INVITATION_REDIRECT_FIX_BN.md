# MASTER WORLD VIP — Auth Invitation Redirect Fix

তারিখ: ১ ডিসেম্বর ২০২৬
Branch: `clean-rebuild-master-world-vip`

## সম্পন্ন source update
- Workflow: `.github/workflows/provision-new-supabase-role-accounts.yml`
- Fix commit: `13c89026314794e6877c5a70ecec87e1089ad7fb`
- Commit URL: https://github.com/rakib12301111-droid/master-world-vip/commit/13c89026314794e6877c5a70ecec87e1089ad7fb
- Workflow URL: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/.github/workflows/provision-new-supabase-role-accounts.yml
- নতুন Auth user invite করার সময় এখন নির্দিষ্ট Production redirect পাঠানো হয়:
  `https://rakib12301111-droid.github.io/master-world-vip/`
- API call-এ `redirect_to` query parameter URL-encode করা হয়েছে।
- Existing Auth user পাওয়া গেলে duplicate invitation পাঠানো হয় না; OWNER/ADMIN mapping-এর existing reuse behavior অপরিবর্তিত।

## Configuration
Supabase Auth URL Configuration-এ Site URL হিসেবে Production GitHub Pages URL এবং Redirect URL allow-list-এ `https://rakib12301111-droid.github.io/**` যোগ করে Save করা হয়েছে—ব্যবহারকারীর স্ক্রিনশট/নিশ্চিতকরণ অনুযায়ী।

## Verification boundary
- GitHub file পুনরায় fetch করে যাচাই: Production redirect constant আছে; encoded `redirect_to` query আছে; পুরোনো redirect-বিহীন invite call নেই।
- এই source edit নিজে থেকে পুরোনো invitation link পরিবর্তন করে না।
- এই নথি লেখার সময় নতুন invitation পাঠানো হয়েছে বা নতুন invitation link কাজ করেছে—এমন দাবি করা হচ্ছে না।
- পুরোনো invitation link `localhost`-এ গেলে সেটি আর ব্যবহার না করে corrected workflow থেকে নতুন invitation পাঠাতে হবে।
- MEMBER invitation আগের HTTP 429 Auth email rate limit-এর কারণে pending ছিল। Rate limit/SMTP readiness যাচাই ছাড়া বারবার workflow চালাবেন না।
- Invitation গ্রহণ, password set, email confirmation এবং role-based login tests এখনও আলাদা pending gate।
- কোনো Production migration, password reset বা secret পরিবর্তন করা হয়নি।

## Latest workflow result — 2026-12-01
- Workflow run #6: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46606500095
- Run ID: `46606500095`; commit: `13c89026314794e6877c5a70ecec87e1089ad7fb`
- GitHub Actions job conclusion: `success`, but the workflow's own output is explicitly `PARTIAL`.
- OWNER: existing Auth account found and reused; role mapping stored and verified (`OWNER|OK`).
- ADMIN: existing Auth account found and reused; role mapping stored and verified (`ADMIN|OK`).
- Database permission boundary: `PERMISSION_CHECK|PASS`.
- MEMBER: Auth invite request returned HTTP 429 (rate limit); no MEMBER invite sent in this run, no MEMBER mapping verified.
- Important: workflow job success does not mean all three invitations or logins are complete. Do not rerun repeatedly while Auth email rate limit remains.
- Still pending: MEMBER invite after quota reset / reliable SMTP; inspect each intended Gmail inbox; each person accepts invitation and sets their own password; test successful login and role permissions for all three roles; keep production login release flag disabled until positive and negative tests pass.
- User action needed for Gmail/password steps: user must open each mailbox and accept the invitation personally. Assistant cannot set or receive their passwords or claim those login tests passed.

## Follow-up verification — 2026-12-01
- GitHub Actions run #6 jobs পুনরায় পরীক্ষা: job completed / conclusion success; তবে পূর্বের log-এ MEMBER invite HTTP 429 এবং workflow result PARTIAL ছিল—এটি এখনও অসম্পূর্ণ।
- Provisioning workflow source পুনরায় পরীক্ষা: নতুন invite-এ Production GitHub Pages redirect ব্যবহৃত হচ্ছে; existing Auth accounts পুনরায় invite না করে reuse করা হয়।
- Connected Gmail connector-এর profile lookup থেকে কোনো mailbox identity পাওয়া যায়নি; তাই এই সেশনে তিনটি Gmail inbox পড়া/acceptance যাচাই করা সম্ভব হয়নি। অন্য mailbox-এর access অনুমান করা হয়নি।
- MEMBER-এর 429 সমস্যার পর নতুন invite workflow পুনরায় চালানো হয়নি; quota reset বা configured custom SMTP-এর প্রমাণ ছাড়া retry করলে একই rate limit হতে পারে।
- এই follow-up-এ কোনো Auth invitation পাঠানো, password পরিবর্তন, Production migration, role mapping পরিবর্তন বা login release flag enable করা হয়নি।
- Current verified status: OWNER/ADMIN role mappings ও DB permission check আগের run-এ PASS; MEMBER invite/mapping, তিনটি invitation acceptance, password setup, এবং তিনটি positive/negative login-permission test এখনও pending।
- Release gate: OWNER, ADMIN, MEMBER—তিনটির live positive/negative authorization tests সফল না হওয়া পর্যন্ত Production Login Release disabled রাখতে হবে।
