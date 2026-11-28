# MASTER WORLD VIP — Staging Custom SMTP Setup (বাংলা)

## উদ্দেশ্য ও নিরাপত্তা সীমা

এই নির্দেশিকা শুধু Supabase Staging project `awatzrapqrteybgspqlq`-এর Auth recovery email সরবরাহ ঠিক করার জন্য। Production project `lztbbrzeuyjkuiyzrsxp`-এ এই নির্দেশিকা প্রয়োগ করবেন না।

Supabase-এর built-in email provider সাধারণত প্রতি project-এ ঘণ্টায় ২টি Auth email পাঠায় এবং শুধু Organization-এর অনুমোদিত team-member email-এ পাঠায়। তাই Member-এর ঠিকানা team member না হলে শুধু অপেক্ষা করলেই সমাধান নাও হতে পারে। Custom SMTP প্রয়োজন। [Supabase official guide](https://supabase.com/docs/guides/auth/auth-smtp)

## ধাপ ১ — SMTP provider প্রস্তুত করুন

Resend, Amazon SES, Postmark, SendGrid বা Brevo-এর মতো SMTP-সমর্থিত provider-এ account/domain verify করে SMTP details সংগ্রহ করুন:
- SMTP Host
- SMTP Port (provider যে port ও encryption mode নির্দেশ করে)
- SMTP Username
- SMTP Password / SMTP credential
- Sender email address (verified domain-এর, যেমন `no-reply@your-domain`)
- Sender name (যেমন `MASTER WORLD VIP`)

নিজের Gmail password ব্যবহার করবেন না। Domain provider-এর নির্দেশনা অনুযায়ী SPF, DKIM এবং DMARC records configure/verify করুন। Auth mail-এ click tracking বন্ধ রাখুন যাতে recovery link পরিবর্তিত না হয়।

## ধাপ ২ — সঠিক Staging project নির্বাচন করুন

1. Supabase Dashboard খুলুন: https://supabase.com/dashboard
2. Project selector থেকে **MASTER-WORLD-VIP-STAGING** নির্বাচন করুন।
3. Project ref অবশ্যই `awatzrapqrteybgspqlq` নিশ্চিত করুন।
4. ভুল করে Production project খুললে থামুন; কোনো setting পরিবর্তন করবেন না।

## ধাপ ৩ — Supabase Auth-এ Custom SMTP সংরক্ষণ করুন

1. Staging project-এর **Authentication** settings খুলুন।
2. **SMTP Settings** / **Custom SMTP** অংশে যান (Dashboard UI-তে menu label সামান্য ভিন্ন হতে পারে)।
3. Custom SMTP enable করুন।
4. Provider থেকে পাওয়া Host, Port, Username, Password, Sender email এবং Sender name পূরণ করুন।
5. Save করুন।
6. Email provider enabled এবং email confirmation enabled আছে নিশ্চিত করুন। নিরাপত্তার জন্য email confirmation বন্ধ করবেন না।
7. **Authentication → Auth Hooks**-এ Send Email Hook enabled থাকলে মনে রাখুন: enabled hook থাকলে SMTP ব্যবহার হবে না; hook-এর mail delivery আলাদা করে configure/test করতে হবে।

SMTP password বা API token ChatGPT, GitHub commit, workflow log, issue, handover file বা source code-এ দেবেন না। SMTP credential Supabase Dashboard-এর secure SMTP settings-এ দিন।

## ধাপ ৪ — সীমা ও redirect যাচাই

1. **Authentication → Rate Limits** খুলুন। Custom SMTP সক্রিয় হলে বর্তমান project/provider limit দেখে উপযুক্ত সীমা নির্ধারণ করুন; provider-এর অনুমোদিত throughput অতিক্রম করবেন না। Supabase-এর বর্তমান guide অনুযায়ী custom SMTP-তে প্রাথমিক সীমা ৩০ email/hour হতে পারে; এটি account/project configuration অনুযায়ী যাচাই করুন।
2. **Authentication → URL Configuration**-এ Staging app-এর Site URL ও recovery redirect URL সঠিক আছে নিশ্চিত করুন। Production URL-এ পাঠাবেন না।
3. Sender domain verification/provider dashboard-এ SPF/DKIM status pass নিশ্চিত করুন।

## ধাপ ৫ — একবারের Member recovery test

1. Custom SMTP save এবং provider verification শেষ হওয়ার আগে Recovery Workflow চালাবেন না।
2. GitHub → `rakib12301111-droid/master-world-vip` → Actions → **MASTER WORLD VIP — Staging Auth Password Recovery Email** খুলুন।
3. Run workflow-তে `member` নির্বাচন করে একবার চালান।
4. Workflow এখন আগের recovery dispatch থেকে ৬০ মিনিটের মধ্যে নতুন dispatch হলে email request পাঠানোর আগেই থামবে। এটি duplicate send কমানোর fail-closed safety guard।
5. Member inbox, Spam/Junk এবং provider delivery log পরীক্ষা করুন।
6. Recovery link ব্যবহার করে Member নিজে Staging Auth password সেট করবেন। তারপর GitHub repository Settings → Secrets and variables → Actions-এ `STAGING_MEMBER_PASSWORD` secret-এ নতুন Staging Auth password privately update করুন।
7. **MASTER WORLD VIP — Staging Auth Preflight Only** চালিয়ে Member email + pinned UID login PASS হয়েছে কি না দেখুন।

## সাফল্য বলতে কী বোঝাবে

- Workflow-এর HTTP 2xx শুধু Supabase Auth recovery request গ্রহণ করেছে বোঝায়; inbox delivery প্রমাণ করে না।
- Provider delivery log-এ delivered/accepted এবং Member inbox-এ recovery email পাওয়া আলাদা করে নিশ্চিত করতে হবে।
- Member recovery link সম্পন্ন করে password secret update করার পর Auth Preflight PASS হলেই login যাচাই সম্পন্ন বলা যাবে।
- SMTP configuration ঠিক হলেই Member password স্বয়ংক্রিয়ভাবে বদলায় না।
- কোনো Production setting, user, password, role, database schema বা migration এই প্রক্রিয়ায় পরিবর্তন করা যাবে না।

## Official references

- https://supabase.com/docs/guides/auth/auth-smtp
- https://supabase.com/docs/guides/auth/testing-auth-flows
- https://supabase.com/docs/guides/auth/general-configuration
