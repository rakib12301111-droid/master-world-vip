-- MASTER WORLD VIP: SECURITY DEFINER ACL hardening
-- Applied to new Supabase project arjgfuerunsxkonfkord under explicit owner approval.
-- Preserve the ensure_rls event trigger; only revoke direct RPC execution by client roles.
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM PUBLIC;
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM anon;
REVOKE EXECUTE ON FUNCTION public.rls_auto_enable() FROM authenticated;

-- These authenticated RPCs retain explicit auth.uid() and OWNER/ADMIN checks.
GRANT EXECUTE ON FUNCTION public.current_admin_permission_scopes() TO authenticated;
GRANT EXECUTE ON FUNCTION public.owner_list_admin_permission_scopes() TO authenticated;
GRANT EXECUTE ON FUNCTION public.owner_manage_admin_permission_scope(uuid, text, boolean) TO authenticated;
GRANT EXECUTE ON FUNCTION public.set_designated_free_admin(uuid, bigint, uuid) TO authenticated;
