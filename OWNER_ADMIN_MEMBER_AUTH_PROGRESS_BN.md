# OWNER / ADMIN / MEMBER Login কাজের অগ্রগতি — ৩০ নভেম্বর ২০২৬

## উদ্দেশ্য
এই নথি OWNER, ADMIN ও MEMBER-এর পৃথক login এবং role authorization পুনর্গঠনের কাজের বর্তমান authoritative progress record। মূল handover ফাইল বড় হওয়ায় এই আলাদা status file তৈরি করা হয়েছে; পরবর্তী handover revision-এ এটিকে link করতে হবে।

## GitHub-এ তৈরি হওয়া পাঁচটি নথি
1. [OWNER_LOGIN_SETUP_BN.md](https://github.com/rakib12301111-droid/master-world-vip/blob/main/OWNER_LOGIN_SETUP_BN.md) — commit aab8dc1f203072260fe94671c5761f2b48d788c7
2. [ADMIN_LOGIN_SETUP_BN.md](https://github.com/rakib12301111-droid/master-world-vip/blob/main/ADMIN_LOGIN_SETUP_BN.md) — commit 7e5699428e4d2d47d7d7b0b4336a6d493fd737b7
3. [MEMBER_LOGIN_SETUP_BN.md](https://github.com/rakib12301111-droid/master-world-vip/blob/main/MEMBER_LOGIN_SETUP_BN.md) — commit ccec945a252dea68d2ddcfecc63356f68f0b4463
4. [ROLE_PERMISSION_MATRIX_BN.md](https://github.com/rakib12301111-droid/master-world-vip/blob/main/ROLE_PERMISSION_MATRIX_BN.md) — commit 387e64945502acfef894d4b06a5280b173b2cd3d
5. [AUTH_TEST_PLAN_BN.md](https://github.com/rakib12301111-droid/master-world-vip/blob/main/AUTH_TEST_PLAN_BN.md) — commit 2d49fd6de104183f465b2f5ad2de9ab6638ae671

## ইতিমধ্যে জানা বাস্তব blocker
- আগের independent Staging login workflow Run #1: https://github.com/rakib12301111-droid/master-world-vip/actions/runs/46372192725
- OWNER, ADMIN, MEMBER—তিনটি job-ই HTTP 400 credential rejection দিয়েছে; 0/3 login success।
- এই generic HTTP 400 দিয়ে account missing বনাম password mismatch আলাদা করে নিশ্চিত করা যায় না।
- Supabase Staging Dashboard/connector access permission issue এবং recovery endpoint HTTP 500-এর root cause আগের handover-এ নথিভুক্ত।
- তাই কোনো role login-কে বর্তমানে successful বলা হচ্ছে না।

## নিরাপত্তা নীতি
- Role server-controlled app_metadata বা protected role table-এ enforce করতে হবে; client-editable user_metadata নয়।
- Owner bootstrap trusted server/admin process ছাড়া নয়।
- Admin-এর ক্ষমতা Owner-এর চেয়ে সীমিত।
- Member কেবল নিজের অনুমোদিত data access করবে।
- RLS ও privileged RPC server-side test ছাড়া শুধু UI hide করে security নিশ্চিত ধরা যাবে না।
- কোনো password, OTP, token, service-role key বা database secret GitHub-এ রাখা যাবে না।
- প্রথমে Staging-এ পরীক্ষা; Production অপরিবর্তিত থাকবে।

## অবস্থা
- [x] পাঁচটি design/setup/test document GitHub main branch-এ commit হয়েছে।
- [ ] Supabase Staging access/authorization blocker সমাধান।
- [ ] তিনটি পৃথক test account-এর UID ও role server-side যাচাই।
- [ ] OWNER / ADMIN / MEMBER আলাদা login success।
- [ ] Role separation, RLS positive/negative tests।
- [ ] Privileged RPC/route authorization tests।
- [ ] সব critical tests pass এবং run evidence সংরক্ষণ।
- [ ] মূল PROJECT_HANDOVER_MASTER_BN.md-এ এই status file-এর link যোগ।

**সততা-সংক্রান্ত নোট:** পাঁচটি ফাইল তৈরি হওয়া মানে login system 100% successful নয়। 100% completion কেবল বাস্তব Auth, RLS, role isolation এবং endpoint tests পাস হলে ঘোষণা করা হবে।
