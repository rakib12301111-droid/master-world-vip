import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

// This endpoint exposes only the public release boolean. It never returns credentials,
// user data, or the underlying control row. The database RPC is service-role-only.
const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "apikey, x-client-info, content-type",
  "Access-Control-Allow-Methods": "GET, OPTIONS",
  "Cache-Control": "no-store",
  "Vary": "Origin",
};

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: corsHeaders });
  if (req.method !== "GET") {
    return Response.json({ error: "Method not allowed", authReleaseEnabled: false }, { status: 405, headers: corsHeaders });
  }

  const url = Deno.env.get("SUPABASE_URL");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !serviceKey) {
    return Response.json(
      { error: "Release control unavailable", authReleaseEnabled: false },
      { status: 503, headers: corsHeaders },
    );
  }

  try {
    const adminClient = createClient(url, serviceKey, {
      auth: { persistSession: false, autoRefreshToken: false },
    });
    const { data, error } = await adminClient.rpc("get_auth_release_enabled");
    if (error || typeof data !== "boolean") {
      return Response.json(
        { error: "Release control unavailable", authReleaseEnabled: false },
        { status: 503, headers: corsHeaders },
      );
    }
    return Response.json({ authReleaseEnabled: data }, { headers: corsHeaders });
  } catch {
    return Response.json(
      { error: "Release control unavailable", authReleaseEnabled: false },
      { status: 503, headers: corsHeaders },
    );
  }
});
