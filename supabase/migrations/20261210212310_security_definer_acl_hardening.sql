-- Restrict the event-trigger helper to database administration only.
-- The ensure_rls event trigger remains enabled; application roles do not need RPC execution.
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM anon;
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM authenticated;

-- Keep the authenticated RPCs that implement the intended OWNER/ADMIN
-- permission model. Their bodies validate auth.uid() and enforce role checks.
GRANT EXECUTE ON FUNCTION public.current_admin_permission_scopes() TO authenticated;
GRANT EXECUTE ON FUNCTION public.owner_list_admin_permission_scopes() TO authenticated;
GRANT EXECUTE ON FUNCTION public.owner_manage_admin_permission_scope(uuid, text, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.set_designated_free_admin(uuid, bigint, uuid) TO authenticated;