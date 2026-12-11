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
  if (authError || !authData.user || !authData.user.email) return Response.json({ error: "Valid email-authenticated session required" }, { status: 401, headers });

  let body: { request_id?: unknown; work_type?: unknown; description?: unknown };
  try { body = await req.json(); } catch { return Response.json({ error: "JSON body required" }, { status: 400, headers }); }

  const requestId = typeof body.request_id === "string" ? body.request_id : "";
  const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
  const workType = typeof body.work_type === "string" ? body.work_type.trim() : "";
  const description = typeof body.description === "string" ? body.description.trim() : "";
  if (!uuid.test(requestId)) return Response.json({ error: "request_id must be a UUID for safe retries" }, { status: 400, headers });
  if (workType.length < 2 || workType.length > 120) return Response.json({ error: "work_type must be 2-120 characters" }, { status: 400, headers });
  if (description.length < 10 || description.length > 12000) return Response.json({ error: "description must be 10-12000 characters" }, { status: 400, headers });

  const admin = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: releaseEnabled, error: releaseError } = await admin.rpc("get_auth_release_enabled");
  if (releaseError || releaseEnabled !== true) return Response.json({ error: releaseError ? "Release control unavailable" : "Authentication is not released", code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, { status: releaseError ? 503 : 423, headers: { ...headers, "Cache-Control": "no-store" } });
  const orderCode = `MWVIP-${crypto.randomUUID().replaceAll("-", "").slice(0, 16).toUpperCase()}`;
  const { data: created, error: createError } = await admin.from("customer_orders").insert({
    order_code: orderCode,
    customer_request_id: requestId,
    customer_user_id: authData.user.id,
    customer_email: authData.user.email,
    work_type: workType,
    description,
    status: "submitted",
    payment_status: "unpaid",
    created_by: authData.user.id,
    metadata: {},
  }).select("id, order_code, status, payment_status, created_at").maybeSingle();

  if (createError?.code === "23505") {
    const { data: existing, error: lookupError } = await admin.from("customer_orders")
      .select("id, order_code, status, payment_status, created_at")
      .eq("customer_request_id", requestId)
      .eq("customer_user_id", authData.user.id)
      .maybeSingle();
    if (lookupError) return Response.json({ error: "Order status could not be checked" }, { status: 503, headers });
    if (existing) return Response.json({ success: true, duplicate: true, order: existing }, { headers: { ...headers, "Cache-Control": "no-store" } });
    return Response.json({ error: "Request identifier already used" }, { status: 409, headers });
  }
  if (createError || !created) return Response.json({ error: "Order request could not be saved" }, { status: 503, headers });

  await admin.from("business_audit_events").insert({
    actor_user_id: authData.user.id,
    actor_kind: "CUSTOMER",
    entity_type: "customer_order",
    entity_id: created.id,
    action: "order_submitted",
    after_state: { order_code: created.order_code, status: created.status, work_type: workType },
  });

  return Response.json({ success: true, duplicate: false, order: created }, { status: 201, headers: { ...headers, "Cache-Control": "no-store" } });
});
