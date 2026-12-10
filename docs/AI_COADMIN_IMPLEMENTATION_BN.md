# MASTER WORLD VIP — AI Co-Administrator বাস্তবায়ন পরিকল্পনা

Last updated: 10 December 2026  
Status: Phase 1 governance + readiness console proposal. এটি কোনো Provider permission, AI execution, database schema, secret, billing বা production release সক্রিয় করে না।

## লক্ষ্য

AI যেন OWNER-এর অনুমোদিত প্রযুক্তিগত কাজ নিজে করতে পারে; OWNER-এর মালিকানা, অর্থ, পরিচয়, recovery, নিরাপত্তা এবং চূড়ান্ত সিদ্ধান্তের ক্ষমতা অক্ষুণ্ণ থাকে। “পূর্ণ ক্ষমতা” মানে সবসময় provider-granted scope-এর মধ্যে সর্বোচ্চ ব্যবহারিক সক্ষমতা—সীমাহীন বা provider-authorization-বহির্ভূত ক্ষমতা নয়।

## ১. বর্তমান বাস্তব অবস্থা — ১০ ডিসেম্বর ২০২৬

| ক্ষেত্র | যাচাইকৃত অবস্থা | সীমাবদ্ধতা |
|---|---|---|
| GitHub | ChatGPT-এর সংযুক্ত GitHub connector-এ repository permission Admin; PR/branch/code/CI পরিচালনার tools উপলব্ধ | এটি ওয়েব অ্যাপের নিজস্ব runtime credential নয় |
| Vercel | ChatGPT connector-এ `master-world-vip-new` ও `master-world-vip-backend` দেখা যায়; নতুন অ্যাপের সর্বশেষ deployment READY | ChatGPT connector access অ্যাপের backend-এ স্বয়ংক্রিয়ভাবে পাওয়া যায় না |
| Supabase | সংযুক্ত account-এ পুরোনো Production project দেখা যায় | লক্ষ্য নতুন project `arjgfuerunsxkonfkord` connector-এ দৃশ্যমান নয়; কোনো নতুন DB write করা হয়নি |
| Railway | account identity/workspace দেখা যায় | accessible project শূন্য; কোনো server provision করা হয়নি |
| App AI | `ai-assistant` authenticated Supabase Edge Function এবং Bengali/English text UI আছে | এটি prompt-response assistant; GitHub/Vercel/Supabase tool executor নয়; provider secret/deployment/live response যাচাই বাকি |
| AI runtime | ChatGPT connector tools এই ChatGPT conversation-এ ব্যবহার করা যায় | ChatGPT subscription নিজে থেকে app-এর মধ্যে API entitlement বা API key দেয় না |

উপরের GitHub/Vercel/Supabase/Railway অবস্থাগুলো ChatGPT connector audit-এর snapshot; এগুলো অ্যাপের নিজস্ব backend connection বা সব provider resource-এর ownership প্রমাণ করে না।

## ২. বাস্তবায়ন ধাপ

### Phase 1 — Governance baseline (সম্পন্ন)
- PR #80-এ OWNER + AI Co-Administrator governance model merge হয়েছে।
- Approval tiers, no-spend policy, role separation, audit, revoke ও human Owner authority নির্ধারিত।

### Phase 2 — Readiness console (এই পরিবর্তনে)
- AI Center-এ বাস্তব connector বনাম app-runtime-এর পার্থক্য স্পষ্টভাবে দেখানো হবে।
- কোন capability VERIFIED, PARTIAL বা BLOCKED তা তারিখসহ দেখানো হবে।
- কোনো কাজ চালু/সফল হয়েছে এমন দাবি করা হবে না, যদি live evidence না থাকে।

### Phase 3 — Server-side operator identity ও policy engine
- AI operator-এর আলাদা non-human identity থাকবে; এটি OWNER-এর account বা session impersonate করবে না।
- প্রতিটি request-এ server-side user/session ও role পুনরায় যাচাই হবে।
- OWNER, ADMIN, MEMBER এবং AI-এর action allowlist server-side প্রয়োগ হবে।
- browser-এ service-role key, provider token, private key বা privileged database credential থাকবে না।
- client-supplied role, approval flag, target project বা permission কখনো বিশ্বাস করা হবে না।

### Phase 4 — Approval + audit ledger
- প্রতিটি action proposal-এ actor, action, resource, exact diff/parameters, risk tier, reason, expiry, idempotency key এবং approval reference থাকবে।
- OWNER approval নির্দিষ্ট action hash, target ও মেয়াদের সঙ্গে বাঁধা থাকবে; এক approval অন্য action-এ পুনর্ব্যবহার করা যাবে না।
- Tier 0 read-only এবং Tier 1 reversible/non-billable কাজ policy অনুযায়ী চলতে পারে।
- Tier 2 release কাজ exact commit-এর passing checks, rollback evidence ও target verification ছাড়া চলবে না।
- Tier 3 production database/RLS/Auth/secrets/login/payment পরিবর্তনে operation-specific authorization, backup/restore ও acceptance gates বাধ্যতামূলক।
- Tier 4 spending, money movement, legal, ownership, recovery বা irreversible action-এ action-এর ঠিক আগে human OWNER confirmation বাধ্যতামূলক।
- audit log append-only হবে; secret বা OTP log করা যাবে না।

### Phase 5 — Provider adapter
- GitHub, Vercel, Supabase ও Railway adapter আলাদা, least-privilege এবং provider-scope aware হবে।
- প্রথমে read-only inventory/diagnostics; পরে আলাদা করে অনুমোদিত write actions।
- প্রতিটি adapter-এ capability probe, timeout, rate limit, cost ceiling, idempotency, safe retry, result verification ও revoke path থাকবে।
- provider-এ resource না দেখা গেলে BLOCKED/NOT ACCESSIBLE দেখাতে হবে; অনুমান করে resource বানানো যাবে না।

### Phase 6 — Security acceptance
- OWNER: অনুমোদিত কাজ PASS; নিজের ownership/recovery অক্ষুণ্ণ।
- ADMIN: কেবল Owner-granted scope; Owner role/permission পরিবর্তন বা নিজেকে elevate করতে পারবে না।
- MEMBER: কেবল নিজের data ও feature; privileged endpoint/API invoke করতে পারবে না।
- AI: explicit delegation-এর বাইরে action প্রত্যাখ্যান করবে; client থেকে role/approval spoof করলেও fail closed হবে।
- replay, duplicate, expired approval, changed action hash, cross-tenant access, missing provider scope, timeout, partial failure এবং emergency revoke পরীক্ষা হবে।
- বাস্তব Staging project-এ acceptance PASS না হওয়া পর্যন্ত Production execution বন্ধ থাকবে।

## ৩. তাৎক্ষণিক নিরাপত্তা নীতি

- বর্তমান AI Assistant-কে এখনই Admin/Owner execution permission দেওয়া হয়নি।
- নতুন Supabase project access না পাওয়া পর্যন্ত target database migration, RLS, Auth বা secrets পরিবর্তন করা হবে না।
- ChatGPT connector connection-কে app runtime credential হিসেবে পুনর্ব্যবহার করা হবে না।
- API inference বা gateway usage-এর সম্ভাব্য খরচ আগে যাচাই করতে হবে; zero-upfront নীতিতে paid API usage অনুমোদিত নয়।
- কোনো API key, GitHub token, Supabase service-role key বা Railway/Vercel credential chat, browser code, Git repository বা workflow log-এ দেওয়া যাবে না।
- Login Release, Wallet, Payment, Referral Reward এবং production migration OFF থাকবে যতক্ষণ তাদের পৃথক approval gates পূরণ না হয়।

## ৪. Completion criteria

AI Co-Administrator-কে “LIVE” বলা যাবে কেবল যখন:
1. target provider accounts/projects-এর exact scope যাচাই হয়েছে;
2. server-side AI identity ও policy engine deploy হয়েছে;
3. action proposal, exact Owner approval, audit এবং emergency revoke কাজ করছে;
4. positive ও negative OWNER/ADMIN/MEMBER/AI tests exact deployed commit-এ PASS;
5. Staging-এ provider actions end-to-end যাচাই হয়েছে;
6. cost ceiling, backup/restore, rollback ও monitoring প্রমাণিত;
7. OWNER-এর independent account recovery ও final authority অক্ষুণ্ণ।

এই Phase 2 পরিবর্তন readiness visibility ও CI safeguards যোগ করে; উপরের runtime completion criteria পূরণ করে না।
