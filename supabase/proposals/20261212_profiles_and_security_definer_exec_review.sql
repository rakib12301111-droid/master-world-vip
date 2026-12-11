-- REVIEWABLE DRAFT ONLY — MASTER WORLD VIP NEW project arjgfuerunsxkonfkord.
-- DO NOT APPLY TO PRODUCTION until this PR is reviewed and separately approved.
-- No function EXECUTE permission is removed from authenticated in this draft:
-- app-side dependency evidence is currently incomplete. PUBLIC/anon are denied;
-- authenticated access is retained only for the four OWNER/ADMIN scope-control
-- functions and set_designated_free_admin, whose bodies enforce OWNER/role checks.
--
-- Profiles: preserve the application's existing SELECT/UPDATE model; remove only
-- excess table-level capabilities which bypass or exceed row-level access controls.
begin;

revoke truncate, references, trigger on table public.profiles from authenticated;

-- Explicitly reconcile the four audited SECURITY DEFINER RPCs.
-- These grants match the intended existing migration contract; no authenticated
-- EXECUTE revocation is proposed until app dependencies are proven absent.
revoke all on function public.current_admin_permission_scopes() from public, anon;
revoke all on function public.owner_list_admin_permission_scopes() from public, anon;
revoke all on function public.owner_manage_admin_permission_scope(uuid, text, boolean) from public, anon;
revoke all on function public.set_designated_free_admin(uuid, bigint, uuid) from public, anon;

grant execute on function public.current_admin_permission_scopes() to authenticated;
grant execute on function public.owner_list_admin_permission_scopes() to authenticated;
grant execute on function public.owner_manage_admin_permission_scope(uuid, text, boolean) to authenticated;
grant execute on function public.set_designated_free_admin(uuid, bigint, uuid) to authenticated;

commit;
