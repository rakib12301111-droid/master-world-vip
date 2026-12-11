import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const cors = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const headers = cors(origin);
  if (origin && (!allowedOrigin || origin !== allowedOrigin)) return Response.json({ error: "Origin not allowed" }, { status: 403, headers });
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "POST") return Response.json({ error: "Method not allowed" }, { status: 405, headers });

  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token || token === authHeader) return Response.json({ error: "Authentication required" }, { status: 401, headers });

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) return Response.json({ error: "Server configuration unavailable" }, { status: 503, headers });

  const auth = createClient(url, anonKey, { auth: { persistSession: false } });
  const { data: authData, error: authError } = await auth.auth.getUser(token);
  if (authError || !authData.user) return Response.json({ error: "Invalid or expired session" }, { status: 401, headers });

  const admin = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: roleRow, error: roleError } = await admin.from("user_roles")
    .select("role").eq("user_id", authData.user.id).maybeSingle();
  if (roleError) return Response.json({ error: "Role verification unavailable" }, { status: 503, headers });
  if (roleRow?.role !== "OWNER" && roleRow?.role !== "ADMIN") {
    return Response.json({ error: "Only OWNER or an authorized ADMIN may recover expired worker leases" }, { status: 403, headers });
  }
  if (roleRow.role === "ADMIN") {
    const { data: scopeRow, error: scopeError } = await admin.from("admin_permission_scopes")
      .select("scope_code").eq("admin_user_id", authData.user.id).eq("scope_code", "work.queue.manage").maybeSingle();
    if (scopeError) return Response.json({ error: "ADMIN permission verification unavailable" }, { status: 503, headers });
    if (!scopeRow) return Response.json({ error: "OWNER has not granted work.queue.manage permission" }, { status: 403, headers });
  }

  let input: { batch_size?: unknown } = {};
  if (req.headers.get("content-length") !== "0") {
    try { input = await req.json(); } catch { input = {}; }
  }
  const batchSize = input.batch_size === undefined ? 100 : Number(input.batch_size);
  if (!Number.isInteger(batchSize) || batchSize < 1 || batchSize > 500) {
    return Response.json({ error: "batch_size must be an integer from 1 to 500" }, { status: 400, headers });
  }

  const { data, error } = await admin.schema("mwvip_private")
    .rpc("recover_expired_worker_jobs", { p_batch_size: batchSize });
  if (error) return Response.json({ error: "Expired lease recovery could not be completed" }, { status: 503, headers });

  const result = Array.isArray(data) ? data[0] : null;
  return Response.json({
    success: Boolean(result),
    recovered_retry: result?.recovered_retry ?? 0,
    exhausted_failed: result?.exhausted_failed ?? 0,
    note: "This endpoint performs manual recovery. The database cron scheduler independently runs expired-lease recovery every five minutes.",
  }, { headers: { ...headers, "Cache-Control": "no-store" } });
});
