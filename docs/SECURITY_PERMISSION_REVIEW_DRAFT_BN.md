# MASTER WORLD VIP — Security Permission Review (Draft)

**Status:** Reviewable draft only. Not applied to Supabase Production. Target project: `arjgfuerunsxkonfkord`.

## Scope and evidence
- Current project inventory shows four user-facing `SECURITY DEFINER` RPCs: `current_admin_permission_scopes()`, `owner_list_admin_permission_scopes()`, `owner_manage_admin_permission_scope(uuid,text,boolean)`, and `set_designated_free_admin(uuid,bigint,uuid)`.
- The current ACL snapshot reports `anon EXECUTE=false` and `authenticated EXECUTE=true` for these four functions. Their definitions include explicit OWNER/role checks and `search_path = ''`.
- Existing source migrations already revoke `PUBLIC`, `anon`, and `authenticated`, then grant `authenticated` for the three permission-scope RPCs; the work-entitlement migration similarly grants `authenticated` for `set_designated_free_admin`. Live ACLs are therefore not identical to the source's historical revoke/regrant sequence, and require reconciliation.
- Repository-wide exact-name search found definitions/migration references but no indexed application call sites. This is not proof that the frontend or deployed bundle does not call them. Therefore **no authenticated EXECUTE permission is removed** in this draft.
- Two additional SECURITY DEFINER functions found in the wider public schema are trigger/service-only functions (`enforce_work_entitlement_policy`, `grant_verified_paid_work_entitlement`); they are outside this four-function change and are not modified.
- `public.profiles` currently grants `SELECT`, `UPDATE`, `TRUNCATE`, `REFERENCES`, and `TRIGGER` to `authenticated`. Existing SELECT/UPDATE RLS policies restrict rows to `auth.uid()`.

## Proposed changes
1. Revoke only `TRUNCATE`, `REFERENCES`, and `TRIGGER` from `authenticated` on `public.profiles`; retain SELECT/UPDATE and existing RLS policies.
2. Explicitly revoke `PUBLIC` and `anon` EXECUTE for the four audited RPCs.
3. Retain `authenticated` EXECUTE for all four until a complete frontend, edge-function, and deployed-client dependency audit plus acceptance tests prove a narrower role is safe.
4. Keep `set_designated_free_admin` available only to authenticated callers with its existing in-function OWNER identity checks. Do not grant it to service_role or anon as part of this change.

## Disposable tests
`supabase/tests/security-permissions-runtime.sql` builds synthetic OWNER/ADMIN/MEMBER identities, applies the three NEW-project foundation migrations and this proposal in a disposable database, then checks:
- anon denied EXECUTE on all four functions;
- authenticated retains the required RPC execution;
- OWNER can list/manage ADMIN scopes and configure the designated free ADMIN;
- ADMIN can read only its assigned scopes and cannot call OWNER-only functions;
- MEMBER receives no ADMIN scopes and cannot call OWNER-only functions;
- profiles retains SELECT/UPDATE, loses TRUNCATE/REFERENCES/TRIGGER, and RLS limits visibility/update to the caller's own profile.

No real Auth users or production data are used.

## Backup/restore gate
Latest successful encrypted backup and disposable restore evidence: GitHub Actions run [48786274786](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48786274786), artifact ID `16523923356`, SHA-256 `c16f0cbcbcee5e4d5b73a287d10d019f8cae3f79f661b72de13166924348a76f`.
Reported restore checks: 14 public tables restored; table-count and public row-count comparisons PASS; encrypted artifact retained 90 days (expiry 2027-03-11 12:51 UTC). This proves the prior backup can be restored in a disposable PostgreSQL environment; it does not prove this new permission proposal has been applied or validated against that restored dump.
The workflow's restore evidence predates this draft. The new disposable suite subsequently passed separately on PostgreSQL 17 in GitHub Actions run [48857292419](https://github.com/rakib12301111-droid/master-world-vip/actions/runs/48857292419), after correcting one test assertion for a void-returning function. This is a synthetic fresh-database migration test; it is not a restore of the encrypted backup. The backup's plaintext metadata reports the same 14-table schema/row-count snapshot, including profiles=0, user_roles=3, admin_permission_scopes=0, owner_work_config=1, and work_entitlements=0. Full encrypted-dump restore plus proposal replay remains a separate gate because the encrypted dump was not decrypted in this review.

## Explicitly not done
- No Supabase SQL executed to change privileges; no migration applied.
- No Login Release, Worker Runtime, Wallet, Payment, or production settings changed.
- No claim that real authenticated OWNER/ADMIN/MEMBER sessions have passed. This suite uses synthetic JWT subject settings in disposable PostgreSQL only.
- This proposal is not approval to merge or apply. Production requires a later, separate approval after code dependency review, CI evidence, restored-dump compatibility, and an explicit migration approval.
