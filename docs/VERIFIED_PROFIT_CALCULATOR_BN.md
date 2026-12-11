# VERIFIED PROFIT CALCULATOR — নিরাপদ ভিত্তি

## হিসাবের শর্ত
- হিসাব কেবল `evidenceStatus=VERIFIED_SETTLED_AND_RECONCILED` হলে হবে।
- Pending invoice, order total, wallet balance, referral entitlement, sponsor promise বা অনুমান Revenue নয়।
- সব অর্থ BDT poisha-তে integer হিসেবে রাখা হয় (৳1 = 100 poisha); floating-point টাকা ব্যবহার করা হয় না।
- Refund, chargeback, payment fee, delivery cost, operating cost, tax/legal reserve, protected member liabilities এবং refund reserve বাদ যাবে।
- Distributable Net Profit ঋণাত্মক হলে প্রদর্শিত লাভ শূন্য; ঘাটতি আলাদা থাকবে।
- Owner allocation কেবল Distributable Net Profit-এর ২০%; Gross Revenue-এর ২০% নয়।
- এই calculator কোনো payout বা withdrawal অনুমোদন করে না। Available Owner Withdrawal সবসময় শূন্য থাকে, যতক্ষণ না পৃথক settlement, reconciliation এবং Owner approval প্রক্রিয়া সম্পন্ন হয়।
- প্রমাণ অনুপস্থিত বা reconciliation অসম্পূর্ণ হলে status `NOT_VERIFIED`, আয়/লাভ/withdrawal শূন্য।

## উদাহরণ
যদি সব deduction ও reserve বাদ দিয়ে Distributable Net Profit ৳10,000 হয়, Owner allocation ৳2,000। এটি শুধু গাণিতিক উদাহরণ; বর্তমান আয় নয়।

## সীমাবদ্ধতা
এটি pure calculation module ও CI test; live database ledger, settlement evidence, OWNER Dashboard integration, payment provider, payout বা production readiness নয়। Live dashboard-এ দেখানোর আগে trusted server-side ledger/RPC, immutable evidence references, access-control tests এবং Owner-only UI integration প্রয়োজন। No production migration or database write is included.
