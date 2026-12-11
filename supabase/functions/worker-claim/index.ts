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

  let input: { lease_seconds?: unknown };
  try {
    input = await req.json();
  } catch {
    return Response.json({ error: "A JSON request body is required" }, { status: 400, headers: corsHeaders });
  }
  const leaseSeconds = input.lease_seconds === undefined ? 300 : Number(input.lease_seconds);
  if (!Number.isInteger(leaseSeconds) || leaseSeconds < 30 || leaseSeconds > 1800) {
    return Response.json({ error: "lease_seconds must be an integer from 30 to 1800" }, { status: 400, headers: corsHeaders });
  }

  const admin = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: releaseEnabled, error: releaseError } = await admin.rpc("get_auth_release_enabled");
  if (releaseError || releaseEnabled !== true) {
    return Response.json({ error: releaseError ? "Release control unavailable" : "Authentication is not released", code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, { status: releaseError ? 503 : 423, headers: { ...corsHeaders, "Cache-Control": "no-store" } });
  }
  const { data: roleRow, error: roleError } = await admin
    .from("user_roles")
    .select("role")
    .eq("user_id", userData.user.id)
    .maybeSingle();

  if (roleError) {
    return Response.json({ error: "Role verification unavailable" }, { status: 503, headers: corsHeaders });
  }
  if (roleRow?.role !== "MEMBER") {
    return Response.json({ error: "Only a mapped MEMBER can claim an assigned job" }, { status: 403, headers: corsHeaders });
  }

  // Enforce Paid entitlement on the server too; the browser preflight is not an authorization boundary.
  const now = new Date().toISOString();
  const { data: entitlements, error: entitlementError } = await admin
    .from("work_entitlements")
    .select("id,plan_code,starts_at,ends_at,quota_limit,quota_used,payment_reference,payment_verified_at")
    .eq("user_id", userData.user.id)
    .eq("status", "active")
    .lte("starts_at", now)
    .order("created_at", { ascending: false })
    .limit(20);

  if (entitlementError) {
    return Response.json({ error: "Work entitlement verification unavailable" }, { status: 503, headers: corsHeaders });
  }
  const hasVerifiedPaidEntitlement = (entitlements ?? []).some((item: any) =>
    item.plan_code === "PAID" &&
    (!item.ends_at || Date.parse(item.ends_at) > Date.now()) &&
    Number.isSafeInteger(Number(item.quota_limit)) &&
    Number(item.quota_used) < Number(item.quota_limit) &&
    Boolean(item.payment_reference) &&
    Boolean(item.payment_verified_at)
  );
  if (!hasVerifiedPaidEntitlement) {
    return Response.json({ error: "An active verified Paid Plan with remaining quota is required" }, { status: 403, headers: corsHeaders });
  }

  const { data, error } = await admin
    .schema("mwvip_private")
    .rpc("claim_next_worker_job", {
      p_worker_id: userData.user.id,
      p_lease_seconds: leaseSeconds,
    });

  if (error) {
    // Do not expose SQL, database details, or internal identifiers to the caller.
    return Response.json({ error: "Worker claim could not be completed" }, { status: 503, headers: corsHeaders });
  }

  const job = Array.isArray(data) ? data[0] : null;
  return Response.json({
    claimed: Boolean(job),
    job: job ? {
      job_id: job.job_id,
      order_id: job.order_id,
      attempt_count: job.attempt_count,
      lease_expires_at: job.lease_expires_at,
      work_type: job.work_type,
      task_description: job.task_description,
      currency: job.currency,
    } : null,
  }, { headers: { ...corsHeaders, "Cache-Control": "no-store" } });
});
