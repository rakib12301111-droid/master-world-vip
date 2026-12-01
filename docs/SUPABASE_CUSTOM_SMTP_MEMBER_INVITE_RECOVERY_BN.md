# Supabase Custom SMTP — MEMBER Invitation unblock (বাংলা)

তারিখ: ১ ডিসেম্বর ২০২৬  
Project ref: arjgfuerunsxkonfkord

## কেন এটি প্রয়োজন

এই প্রকল্পের built-in Supabase email sender বর্তমানে প্রতি ঘণ্টায় সর্বোচ্চ 2টি Auth email পাঠাতে পারে এবং শুধু Organization-এর pre-authorized team email-এ পাঠায়। Supabase Auth invitation-সহ সব email একই quota ব্যবহার করে। তাই MEMBER invitation HTTP 429-এ আটকে আছে। কেবল quota reset-এর জন্য অপেক্ষা করলেই তিনটি Gmail address-এ invitation নিশ্চিত হবে না; Custom SMTP ব্যবহার করতে হবে।

Official references:
- https://supabase.com/docs/guides/auth/auth-smtp
- https://supabase.com/docs/guides/auth/testing-auth-flows
- https://supabase.com/docs/guides/auth/rate-limits

## Owner-এর Android থেকে করণীয়

1. Supabase Dashboard-এ নতুন project MASTER-WORLD-VIP-NEW খুলুন (ref arjgfuerunsxkonfkord)।
2. **Authentication → Emails → SMTP Settings** খুলুন।
3. SMTP provider-এ account তৈরি করে provider-এর দেওয়া SMTP host, port, username, password সংগ্রহ করুন।
4. Supabase SMTP Settings-এ Custom SMTP enable করুন।
5. Provider-এর নির্দেশ অনুযায়ী SMTP host, port, username, password বসান।
6. Sender email হিসেবে provider-এ verify করা email/domain ব্যবহার করুন; Sender name দিন MASTER WORLD VIP।
7. Save করুন।
8. Provider যদি SPF/DKIM/DMARC DNS records দেয়, সেগুলো provider-এর নির্দেশ অনুযায়ী domain DNS-এ যোগ ও verify করুন।
9. **Authentication → Rate Limits**-এ email sending limit দেখে প্রয়োজনমতো নিরাপদ সীমা নির্ধারণ করুন। নতুন Custom SMTP setup-এ Supabase-এর প্রাথমিক সীমা সাধারণত 30 email/hour; provider-এর নিজের limit-ও মানতে হবে।

## নিরাপত্তা

- SMTP password বা provider API key কখনো ChatGPT chat, GitHub repository, source code বা screenshot-এ পাঠাবেন না।
- SMTP credentials শুধু Supabase Dashboard-এর SMTP Settings-এ নিজে বসাবেন।
- SMTP provider-এর sender/domain verify না হওয়া পর্যন্ত real invitations পাঠাবেন না।
- Existing OWNER ও ADMIN invitation আবার পাঠানোর দরকার নেই। MEMBER-এর missing invitation-টিই পরবর্তী provisioning run-এ পাঠাতে হবে।
- Custom SMTP Save এবং test delivery নিশ্চিত হওয়ার আগে provisioning workflow বারবার চালাবেন না।
- Email invite গ্রহণ করে প্রত্যেক account owner নিজে password সেট করবেন।

## পরবর্তী verified sequence

1. Custom SMTP Save এবং provider delivery test PASS.
2. Provisioning workflow একবার চালানো; OWNER/ADMIN existing accounts reuse হবে, MEMBER-এর missing invitation পাঠানো হবে।
3. Read-only verification-এ OWNER, ADMIN, MEMBER — তিনটি role mapping OK.
4. তিনজন নিজ নিজ mailbox থেকে invitation accept করে password সেট করবেন।
5. Live login positive tests এবং role-crossing negative tests চালানো।
6. সব live tests PASS না হওয়া পর্যন্ত frontend login release flag বন্ধ থাকবে।
