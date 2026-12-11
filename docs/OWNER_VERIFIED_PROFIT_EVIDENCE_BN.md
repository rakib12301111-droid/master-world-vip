# OWNER Verified Profit Evidence — নিরাপদ হিসাব

## উদ্দেশ্য
OWNER Dashboard-এ কেবল signature-verified payment event এবং পুরোপুরি settled matching customer order থেকে আসা আয় দেখানো। কোনো invoice, pending order, estimated revenue বা wallet balance-কে income ধরা হবে না।

## Evidence ledger
- `owner_verified_profit_evidence` append-only; UPDATE/DELETE trigger দ্বারা নিষিদ্ধ।
- Service-role-only posting function payment event, provider transaction reference, payload SHA-256 এবং order settlement মিলিয়ে দেখে।
- Duplicate retry একই evidence ফিরিয়ে দেয়; payload বদলালে idempotency collision reject হয়।
- সব deduction BDT/USD currency-তে আলাদা করে রেকর্ড হয়: refund, chargeback, provider fee, delivery/operating cost, tax/legal reserve, protected Member liability, refund reserve।
- Distributable Net Profit = সর্বোচ্চ(0, settled gross − সব deductions)।
- Owner allocation = Distributable Net Profit-এর ২০%।
- Withdrawal সবসময় শূন্য; payout-এর জন্য পৃথক settlement এবং Owner approval প্রয়োজন।

## Dashboard
`owner_get_verified_profit_summary()` কেবল canonical `user_roles.role='OWNER'` account-কে অনুমতি দেয়। Admin/Member call reject হবে। কোনো evidence row না থাকলে `NOT_VERIFIED`, সব totals শূন্য, এবং কোনো withdrawal available নয়।

## Release boundary
এই PR-এ migration proposal, disposable PostgreSQL runtime tests এবং UI integration আছে। এটি live Supabase database-এ apply করা হয়নি; কোনো payment provider connected নয়; existing empty ledger-কে verified income হিসেবে গণ্য করা হয়নি। Production application-এর আগে encrypted backup, successful restore, full migration-order review, RLS/RBAC audit, Supabase Support access resolution এবং explicit `APPLY-MASTER-WORLD-VIP-MIGRATIONS` approval আবশ্যক।
