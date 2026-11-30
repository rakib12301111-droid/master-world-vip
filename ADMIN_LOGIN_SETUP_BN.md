# ADMIN Login ও Access Setup — MASTER WORLD VIP

## উদ্দেশ্য
ADMIN হলো সীমিত ক্ষমতার পরিচালনাকারী। Admin-এর আলাদা login identity থাকবে; Admin কখনো Owner-এর সমান ক্ষমতা পাবে না।

## নিরাপত্তার বাধ্যতামূলক নিয়ম
1. Admin role কেবল trusted server-side process দিয়ে assign/remove হবে।
2. Client-editable user_metadata থেকে Admin privilege বিশ্বাস করা যাবে না।
3. Admin test account-এর UID Owner ও Member UID থেকে আলাদা হতে হবে।
4. Admin credentials ও API secrets repository-তে রাখা যাবে না।
5. প্রতিটি privileged action server-side authorization ও audit logging-এর অধীনে থাকবে।

## অনুমোদিত কাজ
- নির্ধারিত সদস্য-সহায়তা ও operational dashboard দেখা।
- নীতিমালা অনুযায়ী Member status/support workflow পরিচালনা।
- অনুমোদিত রিপোর্ট ও audit view দেখা।
- অনুমোদিত সীমার মধ্যে content/operations পরিচালনা।

## নিষিদ্ধ কাজ
- Owner role assign করা বা Owner identity পরিবর্তন।
- service-role key, database password বা secret দেখা।
- অনুমতি ছাড়া payout, ledger balance বা financial record পরিবর্তন।
- RLS bypass বা অন্য Admin-এর ক্ষমতা নিজের কাছে নেওয়া।
- Production migration/irreversible action এককভাবে অনুমোদন করা।

## গ্রহণযোগ্যতার প্রমাণ
- Admin login সফল এবং server-side role ADMIN।
- Admin-অনুমোদিত কাজ সফল।
- Owner-only কাজ Admin-এর জন্য denied।
- Member-only ব্যক্তিগত ডেটা অন্য সদস্যের কাছে প্রকাশ না হয়।
- প্রতিটি privileged action audit log-এ থাকে।

## বর্তমান অবস্থা
**ডকুমেন্ট তৈরি হয়েছে; বাস্তব Auth/RLS/RPC পরীক্ষা এখনো সম্পন্ন বলে দাবি করা হচ্ছে না।**
