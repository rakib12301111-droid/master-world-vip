# MASTER WORLD VIP — Automatic Work Plan Access Policy
**তারিখ:** ১ ডিসেম্বর ২০২৬  
**অবস্থা:** মালিকের সর্বশেষ নির্দেশ অনুযায়ী অনুমোদিত Product Policy

## ১. সবার জন্য Automatic Work System
MASTER WORLD VIP-এর Automatic Work System OWNER, ADMIN এবং MEMBER—সবার অ্যাকাউন্টে উপলভ্য থাকবে। তবে সিস্টেমে প্রবেশের সুযোগ থাকা আর Free Plan-এ কাজ করার অধিকার এক বিষয় নয়।

## ২. নির্দিষ্ট Admin-এর Free Plan
- কেবল মালিক-নির্ধারিত একটি নির্দিষ্ট Admin account Free Plan entitlement পাবে।
- ওই Admin Free Plan দিয়ে নিজের অনুমোদিত Auto Work চালাতে পারবেন।
- একই Admin চাইলে Paid Plan-ও কিনতে পারবেন।
- Free entitlement অন্য Admin বা কোনো Member-কে transfer, copy, share বা inherit করা যাবে না।
- কোন Admin account-টি Free entitlement পাবে, তা verified Auth user ID দিয়ে server-side owner-controlled configuration-এ নির্ধারিত হবে; email বা user-editable metadata দিয়ে নয়।

## ৩. Member-এর Paid-only access
- সব Member Automatic Work-এর feature দেখতে/ব্যবহার করতে পারবেন কেবল সক্রিয় ও যাচাইকৃত Paid Plan থাকলে।
- Member-এর জন্য Free Plan নেই; Free entitlement, trial বা Admin quota Member-এ প্রয়োগ হবে না।
- Paid Plan expired, cancelled, unpaid, refunded, disputed বা suspended হলে নতুন কাজ claim/submit/assign/execute বন্ধ হবে; existing jobs-এর settlement/refund policy আলাদা করে প্রয়োগ হবে।

## ৪. Paid Plan eligibility
- নির্দিষ্ট Free Admin-সহ OWNER/ADMIN চাইলে Paid Plan কিনতে পারবেন।
- Member-ও Paid Plan কিনে Auto Work ব্যবহার করবেন।
- Paid entitlement payment verification/settlement-এর পর server-side active হবে; client-side payment success screen একা যথেষ্ট নয়।
- duplicate payment, replay, forged callback, self-referral/abuse এবং plan transfer প্রতিরোধ করতে হবে।

## ৫. বাধ্যতামূলক server-side enforcement
একই entitlement check নিচের প্রতিটি প্রবেশপথে প্রয়োগ করতে হবে:
- Public/API endpoints ও Edge Functions
- customer order intake ও order assignment
- member task claim/submit
- scheduler, queue producer/consumer ও background worker
- retry, webhook, cron এবং internal service invocation
- wallet earning, settlement ও payout eligibility

UI-তে button লুকানো বা route guard একা নিরাপত্তা নয়। Trusted server-side identity ও database entitlement যাচাই বাধ্যতামূলক। OWNER/ADMIN role নিজে থেকে Free Plan দেয় না; কেবল নির্দিষ্ট allowlisted Admin account পাবে।

## ৬. প্রস্তাবিত entitlement data model
বাস্তব schema audit ও বিদ্যমান table compatibility যাচাইয়ের পরে migration তৈরি করতে হবে। অন্তত এই তথ্যগুলো server-controlled হতে হবে:
- user_id (Auth UUID)
- plan_code (ADMIN_FREE / PAID)
- status (active, expired, suspended, cancelled, refunded)
- starts_at, ends_at
- work_limit / quota এবং usage counters
- payment_reference (Paid plan-এর ক্ষেত্রে)
- granted_by, audit timestamps

একজন নির্দিষ্ট Admin-এর Free entitlement-এর uniqueness database constraint বা secure owner-controlled configuration দিয়ে enforce করতে হবে। Member-এর ADMIN_FREE entitlement insert/update server-side প্রত্যাখ্যান করবে।

## ৭. Acceptance tests — login ও work activation-এর আগে
1. নির্ধারিত Admin + Free Plan: অনুমোদিত কাজ চালাতে পারবেন।
2. একই Admin + Paid Plan: Paid Plan সুবিধাও পাবেন।
3. অন্য Admin + Free Plan: প্রত্যাখ্যাত।
4. Member + কোনো Paid Plan নেই: প্রত্যাখ্যাত।
5. Member + active Paid Plan: অনুমোদিত।
6. Member + expired/refunded/suspended Paid Plan: নতুন কাজ প্রত্যাখ্যাত।
7. Client payload পরিবর্তন করে plan/role/quota বাড়ানো: প্রত্যাখ্যাত।
8. Scheduler/worker/queue/API direct invocation-এ একই নিয়ম কার্যকর।
9. Free entitlement transfer/duplicate করা: প্রত্যাখ্যাত।
10. Payment webhook duplicate/replay: দ্বিতীয়বার entitlement বা wallet credit নয়।

## ৮. Release gate
এই নীতি source code ও disposable tests-এ বাস্তবায়ন এবং যাচাই করতে হবে; তারপর production schema audit, recoverable backup/restore, approved migration, Auth provisioning, JWT/role tests ও end-to-end plan tests সম্পন্ন করতে হবে। কোনো ধাপ যাচাই না হলে Production login/Auto Work activation চালু করা যাবে না.