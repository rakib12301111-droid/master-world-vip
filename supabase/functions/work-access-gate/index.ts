import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const corsFor = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const corsHeaders = corsFor(origin);
  if (origin && (!allowedOrigin || origin !== allowedOrigin)) {
    return Response.json({ error: "Origin not allowed" }, { status: 403, headers: corsHeaders });
  }
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") {
    return Response.json({ error: "Method not allowed" }, { status: 405, headers: corsHeaders });
  }

  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token || token === authHeader) {
    return Response.json({ error: "Missing bearer token" }, { status: 401, headers: corsHeaders });
  }

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) {
    return Response.json({ error: "Server configuration unavailable" }, { status: 503, headers: corsHeaders });
  }

  const authClient = createClient(url, anonKey, { auth: { persistSession: false } });
  const { data: userData, error: userError } = await authClient.auth.getUser(token);
  if (userError || !userData.user) {
    return Response.json({ error: "Invalid or expired session" }, { status: 401, headers: corsHeaders });
  }

  const admin = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: releaseEnabled, error: releaseError } = await admin.rpc("get_auth_release_enabled");
  if (releaseError || releaseEnabled !== true) {
    return Response.json({ error: releaseError ? "Release control unavailable" : "Authentication is not released", code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, { status: releaseError ? 503 : 423, headers: { ...corsHeaders, "Cache-Control": "no-store" } });
  }
  const userId = userData.user.id;
  const now = new Date().toISOString();

  const [{ data: roleRow, error: roleError }, { data: config, error: configError }, { data: entitlements, error: entitlementError }] = await Promise.all([
    admin.from("user_roles").select("role").eq("user_id", userId).maybeSingle(),
    admin.from("owner_work_config").select("designated_free_admin_id,free_admin_quota").eq("singleton", true).maybeSingle(),
    admin.from("work_entitlements")
      .select("id,plan_code,status,starts_at,ends_at,quota_limit,quota_used,payment_reference,payment_verified_at")
      .eq("user_id", userId)
      .eq("status", "active")
      .lte("starts_at", now)
      .order("created_at", { ascending: false })
      .limit(20),
  ]);

  if (roleError || configError || entitlementError) {
    return Response.json({ error: "Work access verification unavailable" }, { status: 503, headers: corsHeaders });
  }
  const role = roleRow?.role;
  if (!["OWNER", "ADMIN", "MEMBER"].includes(role)) {
    return Response.json({ error: "No authorized application role" }, { status: 403, headers: corsHeaders });
  }

  if (role === "ADMIN") {
    const { data: scopeRow, error: scopeError } = await admin.from("admin_permission_scopes")
      .select("scope_code").eq("admin_user_id", userId).eq("scope_code", "work.read").maybeSingle();
    if (scopeError) return Response.json({ error: "ADMIN permission verification unavailable" }, { status: 503, headers: corsHeaders });
    if (!scopeRow) return Response.json({ allowed: false, role, reason: "OWNER has not granted work.read permission" }, { status: 403, headers: corsHeaders });
  }

  const active = (entitlements ?? []).filter((item: any) =>
    (!item.ends_at || Date.parse(item.ends_at) > Date.now()) &&
    Number.isSafeInteger(Number(item.quota_limit)) &&
    Number(item.quota_used) < Number(item.quota_limit)
  );

  const freeAdmin = active.find((item: any) =>
    item.plan_code === "ADMIN_FREE" &&
    role === "ADMIN" &&
    config?.designated_free_admin_id === userId &&
    Number(item.quota_limit) === Number(config?.free_admin_quota)
  );
  const paid = active.find((item: any) =>
    item.plan_code === "PAID" &&
    Boolean(item.payment_reference) &&
    Boolean(item.payment_verified_at)
  );
  const entitlement = paid ?? freeAdmin;

  if (!entitlement) {
    return Response.json({
      allowed: false,
      role,
      reason: role === "MEMBER"
        ? "An active, verified Paid Plan is required. Members do not receive a Free Plan."
        : "No active eligible Work Plan. Admin Free access is restricted to the single owner-designated Admin account.",
    }, { status: 403, headers: { ...corsHeaders, "Cache-Control": "no-store" } });
  }

  return Response.json({
    allowed: true,
    user_id: userId,
    role,
    plan_code: entitlement.plan_code,
    entitlement_id: entitlement.id,
    quota_remaining: Number(entitlement.quota_limit) - Number(entitlement.quota_used),
    note: "Access check only. Job creation must atomically reserve quota and verify customer-funded order state.",
  }, { headers: { ...corsHeaders, "Cache-Control": "no-store" } });
});
