# MASTER WORLD VIP — Payment Provider Sandbox Onboarding (বাংলা)

**উদ্দেশ্য:** Staging-এ SSLCOMMERZ, bKash এবং Nagad-এর বৈধ Merchant Sandbox সংযোগ প্রস্তুত করা। এই নথি কোনো Merchant approval বা live payment চালু হয়েছে বলে দাবি করে না।

## সিদ্ধান্ত ও সংযোগের অগ্রাধিকার

1. **SSLCOMMERZ — প্রথমে:** Developer portal-এ সরাসরি Sandbox Account registration পাওয়া যায়। Sandbox transaction real money নেয় না। Official docs অনুযায়ী session create → IPN receive → Order Validation API—এই তিন ধাপ সম্পূর্ণ না হলে Wallet credit হবে না।
   - Sandbox registration: https://sandbox-gw.sslcommerz.com/register
   - Developer registration: https://developer.sslcommerz.com/registration/
   - API docs: https://developer.sslcommerz.com/doc/v4/
   - Test এবং Live endpoint আলাদা; Live endpoint কখনো Staging configuration-এ গ্রহণ করা যাবে না।

2. **bKash Merchant / Payment Gateway — দ্বিতীয়:** Official Merchant/Online Business application করতে হবে। bKash-এর official form-এ Merchant/Shop name, contact, phone, business address/type, NID, trade-license status/number/expiry, bank-account status এবং website/app URL চাওয়া হতে পারে। আবেদন যাচাইয়ের পর bKash পরবর্তী onboarding/technical credentials দেবে।
   - Merchant application: https://www.bkash.com/en/business/merchant
   - Online Business application: https://www.bkash.com/en/business/online-business
   - Official business overview: https://www.bkash.com/en/business

3. **Nagad Merchant — তৃতীয়:** Official Nagad site-এর “নগদ মার্চেন্ট হোন” entry point দিয়ে merchant onboarding/contact request করতে হবে। Public official pages থেকে verified developer sandbox credential বা complete public API onboarding process এই পর্যায়ে নিশ্চিত করা যায়নি। Nagad থেকে written sandbox/API documentation ও credentials পাওয়ার আগে কোনো endpoint বা signature scheme অনুমান করা যাবে না।
   - Official Merchant entry: https://nagad.com.bd/services/?service=merchant-pay
   - Official site: https://nagad.com.bd/

## Security / credential handling

- কোনো Store ID, Store Password, App Key, App Secret, username/password, private key, webhook secret বা API token GitHub source, issue, commit, chat, browser JavaScript বা public config-এ রাখা যাবে না।
- Credentials শুধু GitHub Actions Secrets অথবা Neon Function-এর protected environment/secret store-এ রাখা হবে; আলাদা Staging নাম ব্যবহার করতে হবে।
- Staging এবং Production credential/endpoint আলাদা; Production secret কখনো Staging-এ ব্যবহার নয়।
- Payment success browser redirect থেকে বিশ্বাস করা যাবে না। Provider server-side validation/status confirmation ও signed/authenticated webhook/IPN verification, amount/currency/order binding, replay protection, idempotency এবং reconciliation সম্পন্ন হওয়ার পরই payment event verified হবে।
- Duplicate callback একই ledger credit দ্বিতীয়বার দিতে পারবে না। Amount, currency, order ID বা merchant account mismatch হলে fail-closed হবে।
- Payout/withdrawal-এর API আলাদা approval ও provider-side settlement proof ছাড়া চালু করা যাবে না। Payment collection approval মানেই payout/disbursement permission নয়।

## Implementation state — 2026-12-01

- Provider-neutral adapter architecture: planned; provider sandbox credentials not yet provisioned.
- SSLCOMMERZ sandbox account: NOT CREATED / NOT VERIFIED.
- bKash Merchant approval and API sandbox credentials: NOT RECEIVED / NOT VERIFIED.
- Nagad Merchant approval and API sandbox credentials: NOT RECEIVED / NOT VERIFIED.
- No payment sandbox request, webhook/IPN, test charge, refund or payout was executed.
- No Production endpoint or credential was used.
- Next step: owner completes provider application(s) and places received Staging-only credentials directly into protected secrets. Never send credentials to ChatGPT.

## Evidence references

- SSLCOMMERZ sandbox registration and integration docs: https://sandbox-gw.sslcommerz.com/docs
- SSLCOMMERZ official sandbox portal: https://sandbox-gw.sslcommerz.com/
- bKash official Merchant application: https://www.bkash.com/en/business/merchant
- bKash official Online Business: https://www.bkash.com/en/business/online-business
- Nagad official Merchant page: https://nagad.com.bd/services/?service=merchant-pay
