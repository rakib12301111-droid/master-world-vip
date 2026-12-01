# MASTER WORLD VIP — Customer Order, 24/7 Worker ও Wallet Backend Design

তারিখ: ১ ডিসেম্বর ২০২৬  
Branch: `clean-rebuild-master-world-vip`  
Target Supabase project: `arjgfuerunsxkonfkord`

## ১. এই নথির অবস্থা

এটি implementation contract ও security design; Production schema, Edge Function বা payment provider চালু হয়েছে—এমন দাবি নয়। বর্তমানে Production-এ কেবল Auth/role foundation এবং work-entitlement foundation migration প্রয়োগ করা হয়েছে। নতুন migration-এর আগে disposable PostgreSQL-এ পরীক্ষা, security review, migration dry-run এবং আলাদা explicit Production approval আবশ্যক।

## ২. মূল নিরাপত্তা ও ব্যবসায়িক নিয়ম

- Customer order কেবল বাস্তব customer submission থেকে তৈরি হবে। Demo/seed order কখনো live order হিসেবে দেখানো যাবে না।
- Payment verified/settled না হওয়া পর্যন্ত order `funded` হবে না এবং worker queue-তে যাবে না।
- একই provider transaction/reference দ্বিতীয়বার credit বা order funding করতে পারবে না।
- Member deposit বাধ্যতামূলক নয়; member-এর কাজের যোগ্যতা server-side entitlement, verified assignment এবং task state দিয়ে নির্ধারিত হবে।
- Browser কখনো wallet balance, payment verification, role, commission বা task completion নিজে নির্ধারণ করতে পারবে না।
- Service-role key কেবল server-side Edge Function/worker secret-এ থাকবে; browser bundle, HTML, GitHub Pages বা logs-এ নয়।
- Owner, Admin, Member permission server-side role mapping দিয়ে যাচাই হবে। UI লুকানো কোনো security control নয়।
- Admin profit কেবল বাস্তব, settled customer income থেকে হিসাব হবে; member refund liability ও operating reserve আলাদা ledger-এ থাকবে।
- কমিশন: high-volume/dollar-based work-এ 35%; সাধারণ BDT work-এ 20%। Currency ledger আলাদা থাকবে; USD থেকে BDT conversion rate, timestamp ও source সংরক্ষণ করতে হবে।
- Free Admin access কেবল Owner-designated এক Admin account-এর জন্য; quota exhausted হলে কাজ auto-pause হবে। Free quota থেকে fake customer income বা member earning তৈরি হবে না।

## ৩. প্রস্তাবিত order lifecycle

`draft → submitted → awaiting_payment → payment_review → funded → queued → assigned → in_progress → submitted_for_review → accepted → settled`

বিকল্প terminal state: `rejected`, `cancelled`, `refunded`, `disputed`.

State transition server-side allowlist দিয়ে হবে। Customer payment callback শুধু payment evidence তৈরি করবে; যাচাই/settlement-এর আগে funded state সেট করতে পারবে না। প্রতিটি transition-এ actor, previous state, next state, timestamp, reason ও idempotency key audit log-এ থাকবে।

## ৪. Worker queue ও assignment

1. Worker শুধু `funded` order থেকে job claim করতে পারবে।
2. Job claim atomic হবে: একই job একাধিক worker claim করতে পারবে না (row lock/skip-locked বা সমতুল্য atomic RPC)।
3. Assignment-এর আগে Member-এর active entitlement, account status, task capability, quota ও fraud/risk hold যাচাই হবে।
4. Lease/heartbeat/attempt counter থাকবে; worker crash হলে lease expiry-র পর retry হবে।
5. Retry idempotent হবে; একই কাজের জন্য duplicate payout বা duplicate quota debit হবে না।
6. Free-plan quota শেষ হলে Admin work auto-pause হবে; silently paid resources বা user funds ব্যবহার করা যাবে না।
7. 24/7 মানে worker service পর্যবেক্ষণ, retry, alert ও recovery সহ নিরবচ্ছিন্নভাবে চালানোর লক্ষ্য—বর্তমান deployment-এ 24/7 SLA প্রমাণিত নয়।

## ৫. Wallet ও ledger contract

প্রস্তাবিত পৃথক immutable ledger:
- `member_wallet_ledger`: member credit/debit, task reward, refund credit, payout hold/release.
- `admin_profit_ledger`: কেবল settled income থেকে প্রাপ্য Admin commission.
- `refund_reserve_ledger`: refund/dispute liability.
- `payment_events`: provider webhook/event id, transaction reference, signature result, amount, currency, event time, idempotency key.
- `fx_rate_snapshots`: USD/BDT rate, source, observed_at.

প্রতিটি ledger row-তে currency, signed amount, source type/id, unique idempotency key, created_at এবং actor/system origin থাকবে। Existing ledger row edit/delete নয়; correction হলে compensating entry হবে। Balance ledger থেকে derive হবে বা transactionally maintained projection হবে—দুই ক্ষেত্রেই reconciliation test বাধ্যতামূলক।

## ৬. Permission matrix (প্রাথমিক)

| কাজ | OWNER | ADMIN | MEMBER | CUSTOMER |
|---|---:|---:|---:|---:|
| সব order/audit দেখা | হ্যাঁ | অনুমোদিত scope | না | নিজের order |
| Order submit | প্রয়োজনে | প্রয়োজনে | না | হ্যাঁ |
| Payment verify/settle | নিয়ন্ত্রিত | নির্দিষ্ট permission | না | না |
| Worker job claim | না | policy অনুযায়ী | assigned job only | না |
| Member wallet read | সব | অনুমোদিত support scope | নিজের | না |
| Ledger entry mutate | না (direct নয়) | না (direct নয়) | না | না |
| Role/owner config | হ্যাঁ, audited | না | না | না |

সব OWNER/Admin privileged action-এ server-side permission, audit record ও negative test আবশ্যক।

## ৭. বাস্তব payment integration-এর আগে প্রয়োজন

- Bangladesh-এ সমর্থিত merchant payment provider নির্বাচন।
- Merchant account/KYC এবং provider sandbox/live credentials।
- Webhook signature verification, replay protection, idempotency, refund/chargeback flow।
- Credentials কেবল Supabase Edge Function secrets-এ যোগ হবে; chat বা source code-এ নয়।
- Sandbox payment success/failure/duplicate/webhook replay/refund tests পাস না হওয়া পর্যন্ত live payment নয়।

## ৮. Implementation order ও acceptance gates

### Phase A — Database design & tests
- Order, payment event, worker job, assignment, audit, wallet এবং profit/refund ledger schema.
- Constraints, unique idempotency keys, indexes, RLS, grants ও private RPC review.
- Disposable PostgreSQL-এ clean apply, duplicate event, race condition, role isolation, rollback/restore tests.
- Migration dry-run only; Production apply নয়।

### Phase B — Order API
- Customer order creation, validation, status read, payment review queue.
- OWNER/ADMIN permission boundaries এবং customer ownership tests.

### Phase C — Worker
- Atomic queue claim, assignment, lease/heartbeat, retries, auto-pause, audit.
- Duplicate execution ও worker crash recovery tests.

### Phase D — Wallet/payment
- Provider sandbox integration, immutable ledger posting, reconciliation, refund reserve.
- USD/BDT separation, 35%/20% rules, FX snapshot tests.

### Phase E — Live release
- SMTP/invitation blocker resolve; তিন role-এর real login ও cross-role denial tests.
- Payment provider production approval, monitoring/alerts, backup/restore rehearsal.
- আলাদা explicit Production migration approval ছাড়া schema apply নয়।

## ৯. বর্তমান বাধা ও নির্ভরতা

- MEMBER invitation এখনো Auth email HTTP 429-এর কারণে আটকে আছে; custom SMTP বা quota reset দরকার।
- OWNER/ADMIN/MEMBER-এর mailbox acceptance/password setup এবং live login tests প্রমাণিত নয়।
- Supabase connector বর্তমানে project access denied দেয়; live schema inspection-এর জন্য অনুমোদিত বিকল্প access প্রয়োজন।
- Payment provider/merchant account নির্বাচন ও sandbox credentials এখনো নেই।
- Existing dashboard এখনো scaffold; order, worker, wallet ও payment live নয়।

## ১০. Release rule

কোনো order, earning, balance, commission বা worker task-কে live/verified বলা যাবে না যতক্ষণ না বাস্তব backend state, audit trail, idempotency, permission tests এবং end-to-end evidence পাওয়া যায়।
