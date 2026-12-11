import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const configuredOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const allowedOrigins = new Set([
  "https://master-world-vip-new.vercel.app",
  ...(configuredOrigin ? [configuredOrigin] : []),
]);
const corsFor = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin && allowedOrigins.has(origin) ? origin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const corsHeaders = corsFor(origin);
  if (origin && !allowedOrigins.has(origin)) {
    return Response.json({ error: "Origin not allowed" }, { status: 403, headers: corsHeaders });
  }
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "POST") {
    return Response.json({ error: "Method not allowed" }, { status: 405, headers: corsHeaders });
  }

  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\\s+/i, "");
  if (!token || token === authHeader) {
    return Response.json({ error: "Missing bearer token" }, { status: 401, headers: corsHeaders });
  }

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) {
    return Response.json({ error: "Server configuration unavailable" }, { status: 503, headers: corsHeaders });
  }

  const adminClient = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  // Fail closed: the same database flag is authoritative for both the browser
  // status endpoint and this authenticated backend gate.
  const { data: releaseEnabled, error: releaseError } = await adminClient.rpc("get_auth_release_enabled");
  if (releaseError || releaseEnabled !== true) {
    return Response.json(
      {
        error: releaseError ? "Release control unavailable" : "Authentication is not released",
        code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED",
      },
      { status: releaseError ? 503 : 423, headers: { ...corsHeaders, "Cache-Control": "no-store" } },
    );
  }

  const authClient = createClient(url, anonKey, { auth: { persistSession: false } });
  const { data: userData, error: userError } = await authClient.auth.getUser(token);
  if (userError || !userData.user) {
    return Response.json({ error: "Invalid or expired session" }, { status: 401, headers: corsHeaders });
  }

  const { data: roleRow, error: roleError } = await adminClient
    .from("user_roles")
    .select("role")
    .eq("user_id", userData.user.id)
    .maybeSingle();

  if (roleError) {
    return Response.json({ error: "Role verification failed" }, { status: 500, headers: corsHeaders });
  }
  if (!roleRow || !["OWNER", "ADMIN", "MEMBER"].includes(roleRow.role)) {
    return Response.json({ error: "No authorized application role" }, { status: 403, headers: corsHeaders });
  }

  let permissionScopes: string[] = [];
  if (roleRow.role === "OWNER") {
    permissionScopes = ["*"];
  } else if (roleRow.role === "ADMIN") {
    const { data: scopeRows, error: scopeError } = await adminClient
      .from("admin_permission_scopes")
      .select("scope_code")
      .eq("admin_user_id", userData.user.id);
    if (scopeError) {
      return Response.json({ error: "ADMIN permission verification failed" }, { status: 503, headers: corsHeaders });
    }
    permissionScopes = (scopeRows ?? []).map((row) => row.scope_code);
  }

  return Response.json(
    { user_id: userData.user.id, role: roleRow.role, permission_scopes: permissionScopes },
    { headers: { ...corsHeaders, "Cache-Control": "no-store" } },
  );
});
