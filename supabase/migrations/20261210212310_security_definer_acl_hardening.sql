-- Restrict the event-trigger helper to database administration only when
-- that legacy helper exists in this database history. Clean rebuilds may not
-- install the optional event-trigger helper at all.
DO $acl$
BEGIN
  IF to_regprocedure('public.rls_auto_enable()') IS NOT NULL THEN
    EXECUTE 'REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM PUBLIC';
    EXECUTE 'REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM anon';
    EXECUTE 'REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM authenticated';
  END IF;
END
$acl$;

-- Keep the authenticated RPCs that implement the intended OWNER/ADMIN
-- permission model. Their bodies validate auth.uid() and enforce role checks.
GRANT EXECUTE ON FUNCTION public.current_admin_permission_scopes() TO authenticated;
GRANT EXECUTE ON FUNCTION public.owner_list_admin_permission_scopes() TO authenticated;
GRANT EXECUTE ON FUNCTION public.owner_manage_admin_permission_scope(uuid, text, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.set_designated_free_admin(uuid, bigint, uuid) TO authenticated;