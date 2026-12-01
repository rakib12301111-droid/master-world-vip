# MASTER WORLD VIP — ১ ডিসেম্বর ২০২৬: DB / Role Mapping / Migration অগ্রগতি

## ১) নতুন DB সরাসরি সংযোগ
- ব্যবহারকারীর সরবরাহ করা GitHub Actions screenshot-এ `New Supabase Encrypted Backup & Restore` workflow সফল; Export roles/schema/data ধাপ 59s-এ সফল।
- এই ফলাফল প্রমাণ করে ওই workflow-এ ব্যবহৃত `NEW_SUPABASE_DB_URL` দিয়ে PostgreSQL export/connection কার্যকর হয়েছিল এবং workflow-এর isolated restore test সম্পন্ন হয়েছে।
- এটি পূর্ণ Supabase Management API বা Auth API access প্রমাণ করে না।
- আলাদা live connector read access এখনো পাওয়া যায়নি: Supabase connected account-এর project list খালি; project ref `arjgfuerunsxkonfkord`-এ direct connector query Permission Denied।
- DB password/URI চ্যাটে প্রকাশিত হওয়ায় প্রকাশিত password rotate করা উচিত; নতুন secret value chat-এ প্রকাশ করা যাবে না।

## ২) `public.user_roles` পরীক্ষা
- Repository source migration `supabase/migrations/20261130120000_secure_role_auth_foundation.sql` আছে, কিন্তু source নিজেই NOT APPLIED চিহ্নিত।
- নতুন target database-এ live table existence/columns/constraints/RLS/grants সরাসরি read-back করা যায়নি; অবস্থা NOT VERIFIED।
- পূর্ববর্তী GitHub read-only diagnostic-এ একই target-এ `public.user_roles` অনুপস্থিত ছিল বলে log পাওয়া গিয়েছিল; backup workflow পরবর্তী সময়ে table তৈরি করে না, কারণ এটি শুধু export/restore করে।

## ৩) OWNER / ADMIN / MEMBER Mapping
- Gmail secret validation আগের diagnostic run-এ PASS ছিল; কিন্তু database role table অনুপস্থিত থাকায় role mapping verification সম্পন্ন হয়নি।
- Live Auth user existence, UUID-to-role row matching, role mismatch বা missing user—কোনোটিই বর্তমান evidence-এ নতুন করে যাচাই করা যায়নি।
- তাই তিনটি role login/mapping-কে complete বা verified বলা যাবে না।

## ৪) Production Migration
- Migration source repository-তে আছে; target database-এ apply হয়েছে এমন কোনো evidence নেই।
- Production migration এখনো NOT APPLIED; safety gate CLOSED।
- বাধ্যতামূলক gates: recoverable encrypted backup, successful isolated restore, `apply_migrations=no` dry-run, এবং আলাদা explicit approval phrase `APPLY-MASTER-WORLD-VIP-MIGRATIONS`।
- ব্যবহারকারীর বর্তমান অনুরোধ সাধারণভাবে কাজ শেষ করার নির্দেশ; নির্দিষ্ট approval phrase নয়। তাই কোনো Production SQL/migration apply, Auth user creation, role insert/update, Edge Function deploy করা হয়নি।

## পরবর্তী একমাত্র অ্যাক্সেস বাধা
Supabase connector-এ owning account/project `arjgfuerunsxkonfkord` দৃশ্যমান/অনুমোদিত করতে হবে। এটি হলে read-only inventory চালিয়ে user_roles ও Auth mapping যাচাই করা যাবে। Supabase Management API access আলাদা; GitHub `SUPABASE_ACCESS_TOKEN` দিয়ে আগের diagnostic HTTP 401 দিয়েছিল বলে handover-এ নথিভুক্ত।

## বর্তমান ফল
- Backup workflow export + encrypted isolated restore: PASS (user-provided run screenshot).
- Workflow-scoped PostgreSQL connection: PASS (same evidence).
- Supabase connector direct read access: BLOCKED.
- Live `user_roles`: NOT VERIFIED.
- OWNER/ADMIN/MEMBER live Auth mapping: NOT VERIFIED.
- Production migration: NOT APPLIED; approval gate CLOSED.
