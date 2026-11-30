# OWNER Login ও Access Setup — MASTER WORLD VIP

## উদ্দেশ্য
OWNER হলো সর্বোচ্চ বিশ্বস্ত প্রকল্প-মালিক অ্যাকাউন্ট। OWNER লগইন আলাদা হবে এবং কেবল নির্ধারিত Owner identity-ই এই ভূমিকা পাবে।

## নিরাপত্তার বাধ্যতামূলক নিয়ম
1. OWNER role কখনো browser/client থেকে user_metadata বা form input দিয়ে নির্ধারণ করা যাবে না।
2. Role server-controlled app_metadata অথবা server-protected role table থেকে যাচাই করতে হবে।
3. Owner bootstrap কেবল trusted server/admin process দিয়ে হবে; public signup-এ Owner role দেওয়া যাবে না।
4. OWNER credentials, service-role key, database password বা recovery secret GitHub-এ রাখা যাবে না।
5. Owner account-এর UID স্থায়ীভাবে নথিভুক্ত হবে; ইমেইল একা identity proof নয়।
6. Owner access-এর জন্য MFA/strong authentication সমর্থন ও recovery পথ নির্ধারণ করতে হবে।
7. Owner account-কে সাধারণ Admin/Member account থেকে পৃথক রাখতে হবে।

## OWNER-এর অনুমতি
- অনুমোদিত global configuration ও role governance।
- Admin ও Member access পরিচালনা, audit দেখা এবং নিরাপত্তা নিয়ন্ত্রণ।
- Production পরিবর্তনের আগে backup/restore ও approval gate যাচাই।
- Owner access ও audit log পর্যালোচনা।

## নিষিদ্ধ
- Client-side role escalation।
- সাধারণ Member/Admin-কে Owner ক্ষমতা দেওয়া।
- লগ/ডকুমেন্টে plaintext credentials রাখা।
- যাচাই ছাড়া Owner login successful ঘোষণা করা।

## গ্রহণযোগ্যতার প্রমাণ
- Owner test account-এর UID এবং server-side role claim মেলে।
- আলাদা Owner login সফল হয়।
- Owner-only route/RPC অনুমোদিত হয়।
- Admin ও Member account Owner-only কাজ করতে পারে না।
- Unauthorized role change প্রত্যাখ্যাত হয়।
- ফলাফল, timestamp, workflow/test run ও commit handover-এ নথিভুক্ত হয়।

## বর্তমান অবস্থা
**ডকুমেন্ট তৈরি হয়েছে; বাস্তব Auth/RLS/RPC পরীক্ষা এখনো সম্পন্ন বলে দাবি করা হচ্ছে না।**
