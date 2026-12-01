import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = "https://rakib12301111-droid.github.io";
const cors = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type, x-worker-scheduler-secret",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});

function constantTimeEqual(a: string, b: string): boolean {
  const left = new TextEncoder().encode(a);
  const right = new TextEncoder().encode(b);
  let difference = left.length ^ right.length;
  const length = Math.max(left.length, right.length);
  for (let i = 0; i < length; i++) difference |= (left[i] ?? 0) ^ (right[i] ?? 0);
  return difference === 0;
}

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const headers = cors(origin);
  if (origin && origin !== allowedOrigin) return Response.json({ error: "Origin not allowed" }, { status: 403, headers });
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "POST") return Response.json({ error: "Method not allowed" }, { status: 405, headers });

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) return Response.json({ error: "Server configuration unavailable" }, { status: 503, headers });

  const configuredSchedulerSecret = Deno.env.get("WORKER_RECOVERY_SCHEDULER_SECRET") ?? "";
  const suppliedSchedulerSecret = req.headers.get("x-worker-scheduler-secret") ?? "";
  const schedulerAuthorized = configuredSchedulerSecret.length >= 32
    && suppliedSchedulerSecret.length >= 32
    && constantTimeEqual(configuredSchedulerSecret, suppliedSchedulerSecret);

  let actorId: string | null = null;
  if (!schedulerAuthorized) {
    if (suppliedSchedulerSecret) return Response.json({ error: "Invalid scheduler credential" }, { status: 401, headers });
    const authHeader = req.headers.get("Authorization") ?? "";
    const token = authHeader.replace(/^Bearer\s+/i, "");
    if (!token || token === authHeader) return Response.json({ error: "Authentication required" }, { status: 401, headers });
    const auth = createClient(url, anonKey, { auth: { persistSession: false } });
    const { data: authData, error: authError } = await auth.auth.getUser(token);
    if (authError || !authData.user) return Response.json({ error: "Invalid or expired session" }, { status: 401, headers });
    actorId = authData.user.id;
  }

  const admin = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  if (!schedulerAuthorized && actorId) {
    const { data: roleRow, error: roleError } = await admin.from("user_roles")
      .select("role").eq("user_id", actorId).maybeSingle();
    if (roleError) return Response.json({ error: "Role verification unavailable" }, { status: 503, headers });
    if (roleRow?.role !== "OWNER" && roleRow?.role !== "ADMIN") {
      return Response.json({ error: "Only OWNER or ADMIN may recover expired worker leases" }, { status: 403, headers });
    }
  }

  let input: { batch_size?: unknown } = {};
  try {
    const raw = await req.text();
    if (raw.length > 0) input = JSON.parse(raw);
  } catch {
    return Response.json({ error: "Invalid JSON request body" }, { status: 400, headers });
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
    trigger: schedulerAuthorized ? "scheduler" : "owner_admin",
    recovered_retry: result?.recovered_retry ?? 0,
    exhausted_failed: result?.exhausted_failed ?? 0,
  }, { headers: { ...headers, "Cache-Control": "no-store" } });
});
