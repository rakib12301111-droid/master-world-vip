import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = "https://rakib12301111-droid.github.io";
const corsFor = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const headers = corsFor(origin);
  if (origin && origin !== allowedOrigin) {
    return Response.json({ error: "Origin not allowed" }, { status: 403, headers });
  }
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "POST") {
    return Response.json({ error: "Method not allowed" }, { status: 405, headers });
  }

  const authorization = req.headers.get("Authorization") ?? "";
  const match = authorization.match(/^Bearer\s+(\S+)$/i);
  if (!match) {
    return Response.json({ error: "A valid bearer session is required" }, { status: 401, headers });
  }

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) {
    return Response.json({ error: "Server configuration unavailable" }, { status: 503, headers });
  }

  const auth = createClient(url, anonKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: authData, error: authError } = await auth.auth.getUser(match[1]);
  if (authError || !authData.user) {
    return Response.json({ error: "Invalid or expired session" }, { status: 401, headers });
  }

  const admin = createClient(url, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: role, error: roleError } = await admin
    .from("user_roles")
    .select("role")
    .eq("user_id", authData.user.id)
    .maybeSingle();

  if (roleError) {
    return Response.json({ error: "Member role could not be verified" }, { status: 503, headers });
  }
  if (role?.role !== "MEMBER") {
    return Response.json({ error: "Only an authenticated MEMBER can view a Member Wallet" }, { status: 403, headers });
  }

  // The member ID is derived only from the verified session; clients cannot select another wallet.
  const { data, error } = await admin
    .schema("mwvip_private")
    .rpc("get_member_wallet_balances", { p_member_user_id: authData.user.id });

  if (error || !Array.isArray(data)) {
    return Response.json({ error: "Wallet balances are temporarily unavailable" }, { status: 503, headers });
  }

  const balances = { BDT: "0", USD: "0" };
  for (const row of data) {
    if (row?.currency === "BDT" || row?.currency === "USD") {
      const amount = Number(row.ledger_balance);
      if (!Number.isFinite(amount)) {
        return Response.json({ error: "Wallet balance response is invalid" }, { status: 503, headers });
      }
      balances[row.currency] = amount.toFixed(4);
    }
  }

  return Response.json(
    { success: true, balances, source: "ledger", read_only: true },
    { headers: { ...headers, "Cache-Control": "no-store" } },
  );
});
