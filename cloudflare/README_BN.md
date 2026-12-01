# MASTER WORLD VIP — Cloudflare Workers API Hub

এই Worker হলো নতুন clean-rebuild branch-এর জন্য একটি নিরাপদ API gateway foundation। এটি এখনো deploy বা live-এ activate করা হয়নি।

## অন্তর্ভুক্ত

- `GET /health`: liveness response।
- `GET /api/v1/status`: integration configuration summary; credential সত্যিই কাজ করছে এমন দাবি করে না।
- `GET /api/v1/auth/session-check`: Supabase Auth-এর `/auth/v1/user` endpoint দিয়ে Bearer session যাচাই করে; কেবল user ID ফেরত দেয়।
- নির্দিষ্ট origin allowlist; অননুমোদিত browser origin 403 পায়।
- unknown API endpoint fail-closed (501); কোনো generic proxy নেই।
- secret/token response বা log-এ প্রকাশ করে না।

## Cloudflare-এ প্রয়োজনীয় configuration

Worker deploy করার আগে Cloudflare Dashboard-এ এই Worker-এর Settings → Variables and Secrets-এ:

- Variable: `APP_ALLOWED_ORIGINS` — সাইটের সঠিক HTTPS origin, comma-separated।
- Variable: `SUPABASE_URL` — নতুন clean-rebuild Supabase project-এর HTTPS URL।
- Secret: `SUPABASE_ANON_KEY` — নতুন project-এর anon/publishable key।

কোনো Service Role Key, database password বা payment secret browser-এ/এই Worker-এর public variable-এ রাখা যাবে না। ভবিষ্যতে server-side privileged operation-এর জন্য আলাদা scoped secret ও explicit authorization design দরকার।

## সীমাবদ্ধতা — এখনো Live নয়

- Supabase session-check সফল হলেও OWNER/ADMIN/MEMBER role এখনো যাচাই করে না।
- GitHub, GitLab, Vercel, Replit, SSLCOMMERZ, bKash, Nagad বা AdSense এখনো সংযুক্ত নয়।
- Database read/write, order, queue, task execution, wallet, commission, payment webhook বা payout endpoint নেই।
- R2 bucket/credentials এবং object read-back এখনো configure/verify করা হয়নি।
- Worker deploy, custom domain/route, production secrets, monitoring, rate limiting ও staging acceptance বাকি।

## Local validation

Repository root থেকে:

```sh
node --test tests/cloudflare-worker.test.mjs
```

Deployment-এর আগে exact Supabase schema/role model, staging access, secrets, CORS origin, abuse/rate limits এবং OWNER/ADMIN/MEMBER negative tests review করতে হবে। Production database migration, live deployment বা payment activation এই source update-এর অংশ নয়।


শেষ যাচাই: source changes-এর পর GitHub Actions `MASTER WORLD VIP Cloudflare Worker Source Check` workflow-এ Node syntax check ও unit tests চালানো হবে; workflow run না পাওয়া পর্যন্ত CI status Pending/Not verified থাকবে।
