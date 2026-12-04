import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const jsonHeaders = { "content-type": "application/json" };

function jsonResponse(status: number, body: Record<string, unknown>) {
  return new Response(JSON.stringify(body), { status, headers: jsonHeaders });
}

function constantTimeEqual(expected: string, supplied: string): boolean {
  if (!expected || expected.length !== supplied.length) return false;
  let mismatch = 0;
  for (let i = 0; i < expected.length; i++) {
    mismatch |= expected.charCodeAt(i) ^ supplied.charCodeAt(i);
  }
  return mismatch === 0;
}

Deno.serve(async (req: Request) => {
  if (req.method !== "POST") return jsonResponse(405, { error: "Method not allowed" });

  const expectedSecret = Deno.env.get("REFERRAL_CRON_SECRET") ?? "";
  const suppliedSecret = req.headers.get("x-cron-secret") ?? "";
  if (!constantTimeEqual(expectedSecret, suppliedSecret)) {
    return jsonResponse(401, { error: "Unauthorized" });
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL") ?? "";
  const serviceRoleKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY") ?? "";
  if (!supabaseUrl || !serviceRoleKey) {
    return jsonResponse(503, { error: "Server configuration incomplete" });
  }

  // Fail closed: this RPC must exist and enforce service_role + funded-reward gates.
  const supabase = createClient(supabaseUrl, serviceRoleKey, {
    auth: { autoRefreshToken: false, persistSession: false },
  });
  const { data, error } = await supabase.rpc("process_eligible_referrals");

  if (error) {
    return jsonResponse(503, {
      error: "Referral processor is not ready; no successful processing was confirmed.",
      code: error.code ?? null,
    });
  }

  return jsonResponse(200, { ok: true, result: data });
});
