-- MASTER WORLD VIP Owner/Admin/Member RBAC acceptance.
-- Synthetic Auth identities only; disposable databases; transaction rolls back all fixtures.
\set ON_ERROR_STOP on
BEGIN;

INSERT INTO auth.users(id,email,email_confirmed_at,confirmed_at)
VALUES
 ('10000000-0000-4000-8000-000000000001','rbac-owner-test@mwvip.invalid',now(),now()),
 ('10000000-0000-4000-8000-000000000002','rbac-admin-test@mwvip.invalid',now(),now()),
 ('10000000-0000-4000-8000-000000000003','rbac-member-test@mwvip.invalid',now(),now())
ON CONFLICT (id) DO NOTHING;

INSERT INTO public.app_user_roles(user_id,role)
VALUES
 ('10000000-0000-4000-8000-000000000001','owner'),
 ('10000000-0000-4000-8000-000000000002','admin'),
 ('10000000-0000-4000-8000-000000000003','member')
ON CONFLICT (user_id) DO UPDATE SET role=excluded.role;

SET LOCAL ROLE authenticated;

DO $rbac_owner$
DECLARE v_count integer;
BEGIN
  PERFORM set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000001',true);
  IF public.get_my_admin_access() <> 'owner' THEN RAISE EXCEPTION 'Owner identity was not resolved as owner'; END IF;
  IF NOT public.owner_set_member_role('10000000-0000-4000-8000-000000000003','moderator') THEN
    RAISE EXCEPTION 'Owner could not grant an allowed non-owner role';
  END IF;
  SELECT count(*) INTO v_count FROM public.get_admin_audit_logs();
  IF v_count < 1 THEN RAISE EXCEPTION 'Owner could not read the role-change audit log'; END IF;
  BEGIN
    PERFORM public.owner_set_member_role('10000000-0000-4000-8000-000000000001','admin');
    RAISE EXCEPTION 'Owner role was unexpectedly mutable';
  EXCEPTION WHEN OTHERS THEN
    IF SQLERRM = 'Owner role was unexpectedly mutable' THEN RAISE; END IF;
  END;
  RAISE NOTICE 'PASS: Owner identity, authorized role grant, audit read, and owner protection';
END
$rbac_owner$;

DO $rbac_admin$
DECLARE v_denied boolean := false; v_count integer;
BEGIN
  PERFORM set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000002',true);
  IF public.get_my_admin_access() <> 'admin' THEN RAISE EXCEPTION 'Admin identity was not resolved as admin'; END IF;
  BEGIN
    PERFORM public.owner_set_member_role('10000000-0000-4000-8000-000000000003','super_admin');
  EXCEPTION WHEN OTHERS THEN v_denied := true;
  END;
  IF NOT v_denied THEN RAISE EXCEPTION 'Admin unexpectedly changed a privileged role'; END IF;
  v_denied := false;
  BEGIN
    PERFORM * FROM public.get_admin_audit_logs();
  EXCEPTION WHEN OTHERS THEN v_denied := true;
  END;
  IF NOT v_denied THEN RAISE EXCEPTION 'Admin unexpectedly read Owner-only audit logs'; END IF;
  RAISE NOTICE 'PASS: Admin has admin identity but cannot grant roles or read Owner-only audit logs';
END
$rbac_admin$;

DO $rbac_member$
DECLARE v_denied boolean := false;
BEGIN
  PERFORM set_config('request.jwt.claim.sub','10000000-0000-4000-8000-000000000003',true);
  IF public.get_my_admin_access() <> 'moderator' THEN RAISE EXCEPTION 'Member role change by Owner was not visible'; END IF;
  BEGIN
    PERFORM public.owner_set_member_role('10000000-0000-4000-8000-000000000002','admin');
  EXCEPTION WHEN OTHERS THEN v_denied := true;
  END;
  IF NOT v_denied THEN RAISE EXCEPTION 'Member unexpectedly changed another account role'; END IF;
  RAISE NOTICE 'PASS: Member cannot grant roles';
END
$rbac_member$;

DO $rbac_privileges$
BEGIN
  IF has_table_privilege('authenticated','public.app_user_roles','SELECT')
     OR has_table_privilege('authenticated','public.app_user_roles','INSERT')
     OR has_table_privilege('authenticated','public.admin_audit_logs','SELECT') THEN
    RAISE EXCEPTION 'Direct authenticated table privileges exceed the intended RPC boundary';
  END IF;
  IF has_function_privilege('anon','public.owner_set_member_role(uuid,text)','EXECUTE')
     OR has_function_privilege('anon','public.get_admin_audit_logs()','EXECUTE') THEN
    RAISE EXCEPTION 'Anonymous role unexpectedly has privileged RPC execution';
  END IF;
  RAISE NOTICE 'PASS: Direct role/audit table access and anonymous privileged RPC access are denied';
END
$rbac_privileges$;

RESET ROLE;
ROLLBACK;
