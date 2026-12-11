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
  const { data: releaseEnabled, error: releaseError } = await admin.rpc("get_auth_release_enabled");
  if (releaseError || releaseEnabled !== true) return Response.json({ error: releaseError ? "Release control unavailable" : "Authentication is not released", code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, { status: releaseError ? 503 : 423, headers: { ...headers, "Cache-Control": "no-store" } });
  const { data: roleRow, error: roleError } = await admin.from("user_roles")
    .select("role").eq("user_id", authData.user.id).maybeSingle();
  if (roleError) return Response.json({ error: "Role verification unavailable" }, { status: 503, headers });
  if (roleRow?.role !== "OWNER" && roleRow?.role !== "ADMIN") {
    return Response.json({ error: "Only OWNER or an authorized ADMIN may review customer orders" }, { status: 403, headers });
  }

  // OWNER retains full authority. ADMIN must hold the explicit OWNER-granted orders.review scope.
  if (roleRow.role === "ADMIN") {
    const { data: scopeRow, error: scopeError } = await admin.from("admin_permission_scopes")
      .select("scope_code")
      .eq("admin_user_id", authData.user.id)
      .eq("scope_code", "orders.review")
      .maybeSingle();
    if (scopeError) return Response.json({ error: "ADMIN permission verification unavailable" }, { status: 503, headers });
    if (!scopeRow) return Response.json({ error: "OWNER has not granted orders.review permission" }, { status: 403, headers });
  }

  let body: { order_id?: unknown; action?: unknown; amount?: unknown; currency?: unknown; reason_code?: unknown };
  try { body = await req.json(); } catch { return Response.json({ error: "JSON body required" }, { status: 400, headers }); }
  const orderId = typeof body.order_id === "string" ? body.order_id : "";
  const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
  if (!uuid.test(orderId)) return Response.json({ error: "Valid order_id required" }, { status: 400, headers });

  if (body.action === "quote") {
    const amount = Number(body.amount);
    const currency = body.currency;
    if (!Number.isFinite(amount) || amount <= 0 || amount > 1000000000000) return Response.json({ error: "A positive approved quote amount is required" }, { status: 400, headers });
    if (currency !== "BDT" && currency !== "USD") return Response.json({ error: "currency must be BDT or USD" }, { status: 400, headers });
    const workClass = currency === "BDT" ? "STANDARD_BDT" : "HIGH_VOLUME_USD";
    const { data: order, error } = await admin.from("customer_orders").update({
      customer_amount: amount,
      currency,
      work_class: workClass,
      status: "awaiting_payment",
      updated_at: new Date().toISOString(),
    }).eq("id", orderId).eq("status", "submitted").eq("payment_status", "unpaid")
      .select("id, order_code, customer_amount, currency, work_class, status, payment_status").maybeSingle();
    if (error) return Response.json({ error: "Quote could not be saved" }, { status: 503, headers });
    if (!order) return Response.json({ error: "Order not found or no longer awaiting review" }, { status: 409, headers });
    await admin.from("business_audit_events").insert({
      actor_user_id: authData.user.id,
      actor_kind: roleRow.role,
      entity_type: "customer_order",
      entity_id: order.id,
      action: "order_quoted",
      after_state: { customer_amount: order.customer_amount, currency: order.currency, work_class: order.work_class, status: order.status },
    });
    return Response.json({ success: true, order }, { headers: { ...headers, "Cache-Control": "no-store" } });
  }

  if (body.action === "reject") {
    const reason = typeof body.reason_code === "string" && /^[A-Z0-9_]{2,64}$/.test(body.reason_code) ? body.reason_code : "ADMIN_REJECTED";
    const { data: order, error } = await admin.from("customer_orders").update({
      status: "rejected", updated_at: new Date().toISOString(),
    }).eq("id", orderId).eq("status", "submitted").eq("payment_status", "unpaid")
      .select("id, order_code, status, payment_status").maybeSingle();
    if (error) return Response.json({ error: "Order could not be rejected" }, { status: 503, headers });
    if (!order) return Response.json({ error: "Order not found or no longer awaiting review" }, { status: 409, headers });
    await admin.from("business_audit_events").insert({
      actor_user_id: authData.user.id,
      actor_kind: roleRow.role,
      entity_type: "customer_order",
      entity_id: order.id,
      action: "order_rejected",
      reason_code: reason,
      after_state: { status: order.status },
    });
    return Response.json({ success: true, order }, { headers: { ...headers, "Cache-Control": "no-store" } });
  }

  return Response.json({ error: "action must be quote or reject" }, { status: 400, headers });
});
