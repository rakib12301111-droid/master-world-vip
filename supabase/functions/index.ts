import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const corsHeaders = {
  "Access-Control-Allow-Origin": "https://master-world-vip-new.vercel.app",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  const json = (data: unknown, status = 200) =>
    new Response(JSON.stringify(data), {
      status,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });

  if (req.method !== "POST") {
    return json({ error: "Method not allowed" }, 405);
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const memberEmail = Deno.env.get("MWVIP_MEMBER_EMAIL");

  if (!supabaseUrl || !serviceKey || !anonKey || !memberEmail) {
    return json({ error: "Server configuration incomplete" }, 500);
  }

  const authorization = req.headers.get("Authorization");
  if (!authorization?.startsWith("Bearer ")) {
    return json({ error: "Authentication required" }, 401);
  }

  const userClient = createClient(supabaseUrl, anonKey, {
    global: { headers: { Authorization: authorization } },
    auth: { persistSession: false },
  });

  const { data: userData, error: userError } =
    await userClient.auth.getUser();

  if (userError || !userData.user) {
    return json({ error: "Invalid session" }, 401);
  }

  const adminClient = createClient(supabaseUrl, serviceKey, {
    auth: { persistSession: false },
  });

  const { data: role, error: roleError } = await adminClient
    .from("user_roles")
    .select("role")
    .eq("user_id", userData.user.id)
    .maybeSingle();

  if (roleError || role?.role !== "OWNER") {
    return json({ error: "OWNER permission required" }, 403);
  }

  const { data: result, error } =
    await adminClient.auth.admin.generateLink({
      type: "recovery",
      email: memberEmail,
      options: {
        redirectTo:
          "https://master-world-vip-new.vercel.app/app/auth/password-update.html",
      },
    });

  if (error || !result?.properties?.action_link) {
    return json({ error: "Recovery link generation failed" }, 500);
  }

  // Do not return or log the one-time recovery link.
  // Secure email delivery must be configured separately.
  return json({
    success: true,
    message: "Recovery link generated; secure email delivery is not configured.",
  });
});