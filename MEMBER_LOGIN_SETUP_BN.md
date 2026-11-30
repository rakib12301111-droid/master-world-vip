# MEMBER Login ও Access Setup — MASTER WORLD VIP

## উদ্দেশ্য
MEMBER হলো সাধারণ ব্যবহারকারী। Member নিজের account ও নিজের অনুমোদিত তথ্য ব্যবহার করবে; অন্য সদস্য বা প্রশাসনিক তথ্য দেখতে পারবে না।

## নিরাপত্তার বাধ্যতামূলক নিয়ম
1. Member signup/login-এর পর default role MEMBER হবে।
2. Member নিজে role, UID, verification state বা permission পরিবর্তন করতে পারবে না।
3. Role server-controlled app_metadata অথবা protected role table-এ যাচাই হবে।
4. প্রতিটি Member-এর UID আলাদা এবং ব্যক্তিগত ডেটা user ID দিয়ে scoped হবে।
5. Password, OTP, access token বা secret কোনো repository file/log-এ রাখা যাবে না।

## অনুমোদিত কাজ
- নিজের profile দেখা ও অনুমোদিত profile field update।
- নিজের account/session পরিচালনা।
- নিজের orders, wallet/ledger ও notifications দেখা—যদি সংশ্লিষ্ট feature সক্রিয় ও RLS-সুরক্ষিত থাকে।
- অনুমোদিত Member pages ব্যবহার।

## নিষিদ্ধ কাজ
- অন্য Member-এর private profile, wallet বা order দেখা/পরিবর্তন।
- Admin/Owner dashboard, RPC বা privileged endpoint চালানো।
- নিজের role বা verification status client থেকে উন্নীত করা।
- অন্যের UID দিয়ে request করে তথ্য নেওয়া।

## গ্রহণযোগ্যতার প্রমাণ
- Member login সফল এবং role MEMBER।
- নিজের data access সফল।
- অন্য Member-এর data access denied।
- Admin/Owner routes ও privileged RPC denied।
- role tampering এবং forged UID request denied।

## বর্তমান অবস্থা
**ডকুমেন্ট তৈরি হয়েছে; বাস্তব Auth/RLS/RPC পরীক্ষা এখনো সম্পন্ন বলে দাবি করা হচ্ছে না।**
