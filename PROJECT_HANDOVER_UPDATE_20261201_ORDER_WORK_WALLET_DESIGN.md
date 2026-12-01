# Handover Update — Customer Order / Worker / Wallet design

তারিখ: ১ ডিসেম্বর ২০২৬  
Branch: `clean-rebuild-master-world-vip`

## নতুন কাজ
- Added `docs/CUSTOMER_ORDER_WORKER_WALLET_BACKEND_DESIGN_BN.md`.
- Commit: `24063c7441a1953d6b145c343b17c761e592ffa6`.
- File: https://github.com/rakib12301111-droid/master-world-vip/blob/clean-rebuild-master-world-vip/docs/CUSTOMER_ORDER_WORKER_WALLET_BACKEND_DESIGN_BN.md

## এতে নির্ধারিত contract
- Real customer order lifecycle ও server-side state transitions.
- Verified/settled payment ছাড়া funded order বা worker queue নয়.
- Idempotent payment events, atomic worker claim, lease/heartbeat/retry ও quota auto-pause.
- পৃথক immutable Member Wallet, Admin Profit, Refund Reserve ও Payment Event ledgers.
- High-volume/USD work 35% এবং ordinary BDT work 20% commission rule; USD/BDT পৃথক হিসাব ও FX snapshot.
- OWNER/ADMIN/MEMBER/CUSTOMER permission matrix, audit trail ও release gates.

## কী এখনো করা হয়নি
- কোনো নতুন database table/migration তৈরি বা Production-এ apply করা হয়নি।
- কোনো Edge Function, queue worker, payment provider বা live wallet চালু করা হয়নি।
- কোনো live payment বা earning তৈরি হয়নি।
- এই design document হলো engineering contract; live feature completion নয়।

## পরবর্তী নিরাপদ ধাপ
1. Repository-তে migration creation/validation workflow ও disposable PostgreSQL test path পর্যালোচনা করে schema implementation তৈরি করা।
2. Order/payment/worker/wallet schemas-এ RLS, grants, idempotency, concurrency ও audit tests যোগ করা।
3. সব disposable tests এবং migration dry-run pass করানো; Production apply-এর জন্য নতুন explicit approval ছাড়া apply নয়।
4. Parallel dependency: Supabase Auth Custom SMTP/429 blocker resolve; OWNER/ADMIN/MEMBER invitation acceptance এবং live role tests সম্পন্ন করা।
5. Payment provider/merchant sandbox নির্বাচন না হওয়া পর্যন্ত live payment integration release নয়।

## বর্তমান release gates অপরিবর্তিত
- Production login disabled.
- MEMBER invite/mapping pending due HTTP 429.
- OWNER/ADMIN mailbox acceptance and all three live login/permission tests unverified.
- Customer Order / Worker / Wallet / Payment backend not live.
