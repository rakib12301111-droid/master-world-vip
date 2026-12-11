import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const cors = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin && allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Vary": "Origin",
});

const json = (body: unknown, status: number, headers: Record<string,string>) =>
  Response.json(body, { status, headers: { ...headers, "Cache-Control": "no-store" } });

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const headers = cors(origin);
  if (origin && (!allowedOrigin || origin !== allowedOrigin)) return json({ error: "Origin not allowed" }, 403, headers);
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "GET" && req.method !== "POST") return json({ error: "Method not allowed" }, 405, headers);

  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token || token === authHeader) return json({ error: "Authentication required" }, 401, headers);

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) return json({ error: "Server configuration unavailable" }, 503, headers);

  const authClient = createClient(url, anonKey, { auth: { persistSession: false } });
  const { data: authData, error: authError } = await authClient.auth.getUser(token);
  if (authError || !authData.user) return json({ error: "Invalid or expired session" }, 401, headers);

  const service = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: releaseEnabled, error: releaseError } = await service.rpc("get_auth_release_enabled");
  if (releaseError || releaseEnabled !== true) return json({ error: releaseError ? "Release control unavailable" : "Authentication is not released", code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, releaseError ? 503 : 423, headers);
  const { data: role, error: roleError } = await service.from("user_roles")
    .select("role").eq("user_id", authData.user.id).maybeSingle();
  if (roleError) return json({ error: "OWNER authorization could not be verified" }, 503, headers);
  if (role?.role !== "OWNER") return json({ error: "Only OWNER may manage ADMIN permissions" }, 403, headers);

  if (req.method === "GET") {
    const [{ data: admins, error: adminsError }, { data: grants, error: grantsError }] = await Promise.all([
      service.from("user_roles").select("user_id").eq("role", "ADMIN"),
      service.from("admin_permission_scopes").select("admin_user_id,scope_code,granted_by,created_at"),
    ]);
    if (adminsError || grantsError) return json({ error: "ADMIN permission inventory unavailable" }, 503, headers);

    const records = await Promise.all((admins ?? []).map(async (row: { user_id: string }) => {
      const { data, error } = await service.auth.admin.getUserById(row.user_id);
      if (error) throw error;
      return { user_id: row.user_id, email: data.user?.email ?? null };
    }));
    return json({
      admins: records.map((admin) => ({
        ...admin,
        scopes: (grants ?? []).filter((grant: { admin_user_id: string }) => grant.admin_user_id === admin.user_id)
          .map((grant: { scope_code: string }) => grant.scope_code),
      })),
      available_scopes: [
        "work.read", "work.queue.manage", "ads.read", "ads.campaigns.manage",
        "orders.read", "orders.review", "subscriptions.read", "wallet.read",
        "integrations.read", "international_income.read"
      ],
    }, 200, headers);
  }

  let body: { admin_user_id?: unknown; scope_code?: unknown; enabled?: unknown };
  try { body = await req.json(); } catch { return json({ error: "JSON body required" }, 400, headers); }
  if (typeof body.admin_user_id !== "string" || typeof body.scope_code !== "string" || typeof body.enabled !== "boolean") {
    return json({ error: "admin_user_id, scope_code and enabled are required" }, 400, headers);
  }

  // Reuse the SQL SECURITY DEFINER RPC under the caller's JWT so auth.uid() is the verified OWNER.
  const caller = createClient(url, anonKey, {
    auth: { persistSession: false, autoRefreshToken: false },
    global: { headers: { Authorization: `Bearer ${token}` } },
  });
  const { data, error } = await caller.rpc("owner_manage_admin_permission_scope", {
    p_admin_user_id: body.admin_user_id,
    p_scope_code: body.scope_code,
    p_enabled: body.enabled,
  });
  if (error) return json({ error: "Permission update rejected by OWNER policy" }, 403, headers);
  return json({ success: data === body.enabled, admin_user_id: body.admin_user_id, scope_code: body.scope_code, enabled: body.enabled }, 200, headers);
});
