# MASTER WORLD VIP — App Connect Security (BN)

## বর্তমান Delivery Scope

এই পরিবর্তনে OWNER-controlled connection registry, encrypted credential storage structure, append-only audit trail এবং server-side role enforcement-এর প্রথম নিরাপদ backend foundation যোগ করা হয়েছে। এটি কোনো provider OAuth integration বা live API adapter-কে নিজে থেকে সম্পূর্ণ করে না।

## Role Policy

- OWNER: provider connection create এবং revoke করতে পারবেন; সব connection metadata দেখতে পারবেন।
- ADMIN: OWNER কর্তৃক `integrations.read` scope দেওয়া থাকলে connection metadata দেখতে পারবেন। ADMIN connect, approve, credential replace বা revoke করতে পারবেন না।
- MEMBER: App Connect endpoint-এ access পাবেন না।

## Credential Safety

- Credential Edge Function-এ AES-256-GCM দিয়ে encrypt হওয়ার পরই database-এ লেখা হয়।
- Encryption key `APP_CONNECTION_ENCRYPTION_KEY` Supabase Edge Function secret হিসেবে configure করতে হবে; এটি GitHub source, browser বা chat-এ রাখা যাবে না।
- Ciphertext ও IV শুধু `mwvip_private.app_connection_credentials`-এ থাকে; API response-এ credential কখনো ফেরত যায় না।
- Database table-গুলোর direct anon/authenticated grants প্রত্যাহার করা হয়েছে; endpoint service role ব্যবহার করে এবং প্রতিটি request-এ caller JWT ও database role যাচাই করে।

## Provider Registry

Allowlist: `openai_api`, `slack`, `google_drive`, `github`, `replit`, `vercel`, `supabase`, `neon`, `cloudflare`, `custom_https`.

Allowlist থাকা মানে provider adapter, OAuth consent, token refresh, webhook বা product-specific API workflow সম্পন্ন—এমন নয়। ChatGPT product-এর সরাসরি OAuth connection নেই; `openai_api` হলো OpenAI API credential integration target, ChatGPT account login নয়।

## Deployment Gate

1. Migration কেবল NEW project `arjgfuerunsxkonfkord`-এ preview করতে হবে।
2. Disposable PostgreSQL-এ schema/RLS tests এবং source security tests PASS হতে হবে।
3. Supabase Edge Function secret `APP_CONNECTION_ENCRYPTION_KEY` secure dashboard/secret manager দিয়ে set করতে হবে।
4. Endpoint deploy করে OWNER/ADMIN/MEMBER positive-negative tests চালাতে হবে।
5. OWNER create/revoke, ADMIN read-only with granted scope, ADMIN denied without scope, MEMBER denied, secret never returned, audit immutable—সব evidence পাওয়া না পর্যন্ত UI Connect controls disabled থাকবে.
6. পুরোনো Production project এবং Wallet/Payment/Referral migrations এই scope-এর বাইরে।
