# MASTER WORLD VIP — Cloudflare Workers API Hub

এই Worker হলো clean-rebuild integration-এর নিরাপদ API gateway foundation। এটি এখনো deploy বা live-এ activate করা হয়নি।

## অন্তর্ভুক্ত

- \`GET /health\`: liveness response।
- \`GET /api/v1/status\`: integration configuration summary; credential আছে মানেই live integration সফল—এমন দাবি করে না।
- \`GET /api/v1/auth/session-check\`: Supabase Auth-এর \`/auth/v1/user\` endpoint দিয়ে Bearer session যাচাই করে; কেবল user ID ফেরত দেয়।
- \`GET /api/v1/auth/role-check\`: Supabase Auth দিয়ে user identity যাচাই করে, তারপর server-only Supabase Secret Key দিয়ে \`public.user_roles\` থেকে role পড়ে। কেবল একটিমাত্র বৈধ OWNER/ADMIN/MEMBER mapping থাকলেই অনুমোদন দেয়।
- নতুন key naming: \`SUPABASE_PUBLISHABLE_KEY\` এবং server-only \`SUPABASE_SECRET_KEY\`; পুরোনো \`SUPABASE_ANON_KEY\` / \`SUPABASE_SERVICE_ROLE_KEY\` শুধু সাময়িক compatibility fallback।
- নির্দিষ্ট origin allowlist; অননুমোদিত browser origin 403 পায়।
- unknown API endpoint fail-closed (501); কোনো generic proxy নেই।
- secret/token response বা log-এ প্রকাশ করে না।

## Cloudflare Worker Secrets

Worker deploy করার আগে Settings → Variables and Secrets-এ:

- Variable: \`APP_ALLOWED_ORIGINS\` — সাইটের সঠিক HTTPS origin, comma-separated।
- Variable: \`SUPABASE_URL\` — নিশ্চিত নতুন clean-rebuild project-এর HTTPS URL।
- Variable: \`SUPABASE_PUBLISHABLE_KEY\` — ওই project-এর \`sb_publishable_...\` key।
- Secret: \`SUPABASE_SECRET_KEY\` — একই project-এর \`sb_secret_...\` key।

Secret Key কখনো browser, Git repository, সাধারণ Variable, chat বা response-এ রাখা যাবে না। Legacy fallback কেবল migration period-এর জন্য; নতুন setup-এ আধুনিক key ব্যবহার করতে হবে। ভুল project-এর URL/key বসানো যাবে না।

## OWNER / ADMIN / MEMBER verification

Request:

\`\`\`http
GET /api/v1/auth/role-check
Authorization: Bearer <Supabase user access token>
\`\`\`

Worker প্রথমে Supabase Auth দিয়ে token যাচাই করে। তারপর নিজের server-side Secret Key ব্যবহার করে ওই Auth UUID-এর \`user_roles.role\` পড়ে। Browser থেকে পাঠানো role, email বা user ID-কে authorization হিসেবে বিশ্বাস করে না।

- বৈধ একক role: 200 এবং role।
- session অনুপস্থিত/অবৈধ: 401।
- role mapping নেই বা অজানা: 403।
- duplicate/ambiguous mapping: 409।
- server-side key বা project config নেই: 503।

এটি source-level implementation ও automated mock test; live project/Worker-এ deploy এবং OWNER/ADMIN/MEMBER real-token positive/negative test না হওয়া পর্যন্ত production permission verification সম্পন্ন বলা যাবে না।

## Payment integrations

bKash Tokenized Checkout এবং Nagad merchant gateway-এর জন্য নিরাপদ integration plan রাখা হয়েছে \`cloudflare/PAYMENTS_BN.md\`-এ। কোনো merchant credential, sandbox access বা live payment endpoint অনুমান করে বসানো হয়নি। Payment create/verify/webhook/payout এখনো live নয়।

## এখনো Live নয়

- Worker deploy, custom domain/route ও production secrets।
- Supabase project URL/Publishable Key/Secret Key-এর live binding/read-back।
- OWNER/ADMIN/MEMBER তিনটি বাস্তব account-এর end-to-end role test।
- GitHub, GitLab, Vercel, Replit, SSLCOMMERZ, bKash, Nagad ও AdSense live API integration।
- Payment order, callback/IPN verification, idempotent settlement, wallet credit/payout।
- R2 bucket, monitoring, rate limiting ও staging acceptance।

## Local validation

Repository root থেকে:

\`\`\`sh
node --check cloudflare/worker.mjs
node --test tests/cloudflare-worker.test.mjs
\`\`\`

Production migration, live deployment, live payment activation বা money movement এই source update-এর অংশ নয়।
