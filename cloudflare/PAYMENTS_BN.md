# MASTER WORLD VIP — bKash ও Nagad Payment Integration Plan

**বর্তমান অবস্থা: Design/source preparation only — কোনো gateway live-এ যুক্ত নয় এবং কোনো real payment নেওয়া হয়নি।**

## bKash

Official developer guidance অনুযায়ী নতুন integration-এর জন্য redirect-based **Tokenized Checkout** প্রস্তাবিত। Customer bKash-hosted checkout page-এ payment approve করে; merchant backend payment create করে এবং provider-এর result/execute flow যাচাই করে।

- Official overview: https://developer.bka.sh/docs/product-overview
- Official developer portal: https://developer.bka.sh/
- Merchant onboarding এবং KYC/চুক্তি সম্পন্ন করতে হবে।
- Sandbox-এর service-specific base URL ও credentials developer portal/onboarding থেকে নিতে হবে।
- Production credentials onboarding শেষ হলে bKash সরবরাহ করে।
- TLS 1.2 বা তার বেশি আবশ্যক।
- Browser-এ App Secret/Username/Password রাখা যাবে না; Cloudflare Worker secret store-এ রাখতে হবে।

## Nagad

Nagad merchant gateway integration-এর জন্য merchant onboarding এবং Nagad কর্তৃপক্ষের দেওয়া সঠিক API specification, sandbox credentials, merchant ID ও key material প্রয়োজন। এই পর্যালোচনায় নির্ভরযোগ্য, public official developer API reference পাওয়া যায়নি; তাই community SDK, পুরোনো endpoint বা অনুমান করা URL-কে production specification হিসেবে ব্যবহার করা হবে না।

- Official business/contact entry: https://nagad.com.bd/
- Merchant onboarding-এর মাধ্যমে লিখিত API specification ও sandbox access নিতে হবে।
- Merchant private key / gateway public key / merchant ID server-side secret store-এ থাকবে।
- Signature generation, callback verification এবং transaction status query Nagad-এর দেওয়া current spec অনুযায়ী implement করতে হবে।

## Required payment safety flow

1. Authenticated user server-এ order তৈরি করবে; client নিজে amount/status নির্ধারণ করতে পারবে না।
2. Server-side price catalogue থেকে amount, currency, order ID ও expiry নির্ধারণ হবে।
3. Provider-এর sandbox checkout session backend থেকে তৈরি হবে।
4. Return URL বা browser redirect-কে payment success-এর প্রমাণ ধরা হবে না।
5. Server callback/IPN পেলে provider-এর official execute/query/validation API দিয়ে transaction যাচাই করবে।
6. Order ID, merchant ID, transaction ID, amount, currency ও final status মিলিয়ে দেখবে।
7. Unique transaction ID এবং idempotency guard দিয়ে duplicate callback আটকাবে।
8. কেবল verified, successful এবং exact-amount transaction settle হবে; তারপর wallet ledger credit হবে।
9. Refund, payout এবং Admin profit আলাদা ledger/event হিসেবে থাকবে। Failed/pending transaction-এ wallet credit হবে না।
10. Sandbox positive/negative, duplicate callback, wrong amount, invalid signature, timeout ও retry tests পাস না করলে production switch নয়।

## Required server-side secrets (names only)

bKash (final names/fields must match the issued merchant spec):
- \`BKASH_ENV\` (sandbox/live)
- \`BKASH_BASE_URL\`
- \`BKASH_USERNAME\`
- \`BKASH_PASSWORD\`
- \`BKASH_APP_KEY\`
- \`BKASH_APP_SECRET\`

Nagad (final names/fields must match the issued merchant spec):
- \`NAGAD_ENV\` (sandbox/live)
- \`NAGAD_BASE_URL\`
- \`NAGAD_MERCHANT_ID\`
- \`NAGAD_MERCHANT_PRIVATE_KEY\`
- \`NAGAD_GATEWAY_PUBLIC_KEY\`

Do not create placeholder values as secrets. Never store any of these values in source control, browser code, chat, or public workflow logs.

## Go-live checklist

- Merchant account approved and current integration spec received.
- Sandbox credentials issued and bound to the correct environment.
- Callback/return URLs registered with provider.
- HTTPS and TLS requirements met.
- Server-side signature/token verification implemented.
- Payment order database constraints and idempotency tests pass.
- Sandbox test evidence reviewed.
- Separate explicit owner approval before enabling live payment or payouts.

**No payment gateway should be described as “connected” until a real sandbox transaction and provider-side verification pass.**
