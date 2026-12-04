import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const corsFor = (origin: string | null) => ({
  "Access-Control-Allow-Origin": allowedOrigin && origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});

const MEMBER_RECOVERY_REDIRECT =
  "https://master-world-vip-new.vercel.app/app/auth/password-update.html";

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
    return Response.json({ error: "OWNER authentication required" }, { status: 401, headers: corsHeaders });
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  const memberEmail = Deno.env.get("MWVIP_MEMBER_EMAIL");
  const resendApiKey = Deno.env.get("RESEND_API_KEY");
  const fromEmail = Deno.env.get("MWVIP_RECOVERY_FROM_EMAIL");

  if (!supabaseUrl || !anonKey || !serviceKey || !memberEmail || !resendApiKey || !fromEmail || !allowedOrigin) {
    return Response.json({ error: "Recovery service is not configured" }, { status: 503, headers: corsHeaders });
  }
  if (memberEmail.toLowerCase() !== "r01609066610@gmail.com") {
    return Response.json({ error: "Configured MEMBER recipient does not match the approved account" }, { status: 503, headers: corsHeaders });
  }

  const authClient = createClient(supabaseUrl, anonKey, { auth: { persistSession: false } });
  const { data: userData, error: userError } = await authClient.auth.getUser(token);
  if (userError || !userData.user) {
    return Response.json({ error: "Invalid or expired session" }, { status: 401, headers: corsHeaders });
  }

  const adminClient = createClient(supabaseUrl, serviceKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: roleRow, error: roleError } = await adminClient
    .from("user_roles")
    .select("role")
    .eq("user_id", userData.user.id)
    .maybeSingle();

  if (roleError) {
    return Response.json({ error: "OWNER permission verification failed" }, { status: 503, headers: corsHeaders });
  }
  if (roleRow?.role !== "OWNER") {
    return Response.json({ error: "OWNER permission required" }, { status: 403, headers: corsHeaders });
  }

  const { data: linkData, error: linkError } = await adminClient.auth.admin.generateLink({
    type: "recovery",
    email: memberEmail,
    options: { redirectTo: MEMBER_RECOVERY_REDIRECT },
  });
  const actionLink = linkData?.properties?.action_link;
  if (linkError || !actionLink) {
    return Response.json({ error: "Recovery link generation failed" }, { status: 502, headers: corsHeaders });
  }

  const emailResponse = await fetch("https://api.resend.com/emails", {
    method: "POST",
    headers: {
      "Authorization": `Bearer ${resendApiKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      from: fromEmail,
      to: [memberEmail],
      subject: "MASTER WORLD VIP — Secure password recovery",
      html: `<p>A password recovery was requested by the MASTER WORLD VIP OWNER.</p>
        <p><a href="${actionLink}">Set a new MASTER WORLD VIP password</a></p>
        <p>This secure link expires. If you did not expect this email, ignore it and contact the OWNER.</p>`,
      text: `A password recovery was requested by the MASTER WORLD VIP OWNER. Open this secure link to set a new password: ${actionLink} . If you did not expect this email, ignore it.`,
    }),
  });

  if (!emailResponse.ok) {
    // Never log or return the one-time recovery link or provider credentials.
    return Response.json({ error: "Email provider rejected delivery", deliveryAccepted: false }, { status: 502, headers: corsHeaders });
  }

  return Response.json(
    { success: true, deliveryAccepted: true, recipient: "configured MEMBER account" },
    { status: 202, headers: { ...corsHeaders, "Cache-Control": "no-store" } },
  );
});
