import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";
import { runTask } from "./lib.ts";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const cors = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS", "Vary": "Origin",
});

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin"), headers = cors(origin);
  if (origin && (!allowedOrigin || origin !== allowedOrigin)) return Response.json({ error: "Origin not allowed" }, { status: 403, headers });
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "POST") return Response.json({ error: "Method not allowed" }, { status: 405, headers });
  const authHeader = req.headers.get("Authorization") ?? "", token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token || token === authHeader) return Response.json({ error: "Authentication required" }, { status: 401, headers });
  const url = Deno.env.get("SUPABASE_URL"), anonKey = Deno.env.get("SUPABASE_ANON_KEY"), serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) return Response.json({ error: "Server configuration unavailable" }, { status: 503, headers });
  const auth = createClient(url, anonKey, { auth: { persistSession: false } });
  const { data: authData, error: authError } = await auth.auth.getUser(token);
  if (authError || !authData.user) return Response.json({ error: "Invalid or expired session" }, { status: 401, headers });
  const admin = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: released, error: releaseError } = await admin.rpc("get_auth_release_enabled");
  if (releaseError || released !== true) return Response.json({ error: releaseError ? "Release control unavailable" : "Authentication is not released", code: releaseError ? "AUTH_RELEASE_CONTROL_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, { status: releaseError ? 503 : 423, headers: { ...headers, "Cache-Control": "no-store" } });
  const { data: roleRow, error: roleError } = await admin.from("user_roles").select("role").eq("user_id", authData.user.id).maybeSingle();
  if (roleError) return Response.json({ error: "Role verification unavailable" }, { status: 503, headers });
  if (!roleRow || !["OWNER", "ADMIN", "MEMBER"].includes(roleRow.role)) return Response.json({ error: "Mapped platform role required" }, { status: 403, headers });
  if (roleRow.role === "ADMIN") {
    const { data: scope, error } = await admin.from("admin_permission_scopes").select("scope_code").eq("admin_user_id", authData.user.id).eq("scope_code", "work.read").maybeSingle();
    if (error) return Response.json({ error: "ADMIN scope verification unavailable" }, { status: 503, headers });
    if (!scope) return Response.json({ error: "OWNER has not granted work.read permission" }, { status: 403, headers });
  }
  const raw = await req.text();
  if (raw.length > 32768) return Response.json({ error: "Task payload exceeds the 32 KB limit" }, { status: 413, headers });
  let input: unknown;
  try { input = JSON.parse(raw); } catch { return Response.json({ error: "JSON body required" }, { status: 400, headers }); }
  if (!input || typeof input !== "object" || Array.isArray(input)) return Response.json({ error: "Task object required" }, { status: 400, headers });
  const task = input as Record<string, unknown>;
  if (task.type === "text_cleanup" || task.type === "word_count") {
    if (typeof task.text !== "string" || task.text.length > 30000) return Response.json({ error: "text must be a string up to 30,000 characters" }, { status: 400, headers });
  } else if (task.type === "csv_summary") {
    if (typeof task.csv !== "string" || task.csv.length > 30000) return Response.json({ error: "csv must be a string up to 30,000 characters" }, { status: 400, headers });
  } else return Response.json({ error: "Unsupported task type" }, { status: 400, headers });
  try {
    const result = runTask(task as Parameters<typeof runTask>[0]);
    return Response.json({ success: true, engine: "free-deterministic-v1", role: roleRow.role, persisted: false, financial_action: false, result }, { headers: { ...headers, "Cache-Control": "no-store" } });
  } catch (error) {
    return Response.json({ error: error instanceof Error ? error.message : "Task processing failed" }, { status: 422, headers });
  }
});
