import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const cors = (origin: string | null) => ({
  "Access-Control-Allow-Origin": allowedOrigin && origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "GET, POST, OPTIONS",
  "Vary": "Origin",
});
const json = (body: unknown, status: number, headers: Record<string, string>) =>
  Response.json(body, { status, headers: { ...headers, "Cache-Control": "no-store" } });

const PROVIDERS = new Set([
  "openai_api", "slack", "google_drive", "github", "replit",
  "vercel", "supabase", "neon", "cloudflare", "custom_https",
]);

function bytesToBase64(bytes: Uint8Array): string {
  let binary = "";
  for (const byte of bytes) binary += String.fromCharCode(byte);
  return btoa(binary);
}
function base64ToBytes(value: string): Uint8Array {
  const binary = atob(value);
  return Uint8Array.from(binary, (char) => char.charCodeAt(0));
}
async function encryptCredential(value: unknown) {
  const encodedKey = Deno.env.get("APP_CONNECTION_ENCRYPTION_KEY") ?? "";
  if (!encodedKey) throw new Error("APP_CONNECTION_ENCRYPTION_KEY is not configured");
  const rawKey = base64ToBytes(encodedKey);
  if (rawKey.length !== 32) throw new Error("APP_CONNECTION_ENCRYPTION_KEY must be a base64-encoded 32-byte key");
  const key = await crypto.subtle.importKey("raw", rawKey, { name: "AES-GCM" }, false, ["encrypt"]);
  const iv = crypto.getRandomValues(new Uint8Array(12));
  const plaintext = new TextEncoder().encode(JSON.stringify(value));
  const encrypted = await crypto.subtle.encrypt({ name: "AES-GCM", iv }, key, plaintext);
  return { ciphertext: bytesToBase64(new Uint8Array(encrypted)), iv: bytesToBase64(iv) };
}

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin");
  const headers = cors(origin);
  if (origin && (!allowedOrigin || origin !== allowedOrigin)) return json({ error: "Origin not allowed" }, 403, headers);
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "GET" && req.method !== "POST") return json({ error: "Method not allowed" }, 405, headers);

  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token || token === authHeader) return json({ error: "Authentication required" }, 401, headers);

  const url = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const serviceKey = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anonKey || !serviceKey) return json({ error: "Server configuration unavailable" }, 503, headers);

  const auth = createClient(url, anonKey, { auth: { persistSession: false } });
  const { data: authData, error: authError } = await auth.auth.getUser(token);
  if (authError || !authData.user) return json({ error: "Invalid or expired session" }, 401, headers);

  const service = createClient(url, serviceKey, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: roleRow, error: roleError } = await service.from("user_roles")
    .select("role").eq("user_id", authData.user.id).maybeSingle();
  if (roleError) return json({ error: "Role verification unavailable" }, 503, headers);
  const role = roleRow?.role;

  if (req.method === "GET") {
    if (role === "ADMIN") {
      const { data: scopes, error } = await service.from("admin_permission_scopes")
        .select("scope_code").eq("admin_user_id", authData.user.id);
      if (error) return json({ error: "ADMIN permission verification unavailable" }, 503, headers);
      if (!(scopes ?? []).some((row: { scope_code: string }) => row.scope_code === "integrations.read")) {
        return json({ error: "OWNER has not granted integrations.read" }, 403, headers);
      }
    } else if (role !== "OWNER") {
      return json({ error: "MEMBER cannot access App Connect" }, 403, headers);
    }
    const { data, error } = await service.from("app_connections")
      .select("id,provider_code,display_name,status,created_at,updated_at,revoked_at")
      .order("created_at", { ascending: false });
    if (error) return json({ error: "Connection inventory unavailable" }, 503, headers);
    return json({ connections: data ?? [], can_manage: role === "OWNER" }, 200, headers);
  }

  // All writes, including revoke, are OWNER-only. ADMIN cannot add, approve, or revoke providers.
  if (role !== "OWNER") return json({ error: "Only OWNER can create or revoke app connections" }, 403, headers);

  let body: { action?: unknown; provider_code?: unknown; display_name?: unknown; credential?: unknown; connection_id?: unknown };
  try { body = await req.json(); } catch { return json({ error: "JSON body required" }, 400, headers); }

  if (body.action === "revoke") {
    if (typeof body.connection_id !== "string") return json({ error: "connection_id is required" }, 400, headers);
    const { data: existing, error: lookupError } = await service.from("app_connections")
      .select("id,provider_code,status").eq("id", body.connection_id).maybeSingle();
    if (lookupError || !existing) return json({ error: "Connection not found" }, 404, headers);
    if (existing.status === "revoked") return json({ success: true, status: "revoked" }, 200, headers);
    const { error: updateError } = await service.from("app_connections")
      .update({ status: "revoked", revoked_at: new Date().toISOString(), updated_at: new Date().toISOString() })
      .eq("id", body.connection_id);
    if (updateError) return json({ error: "Connection revoke failed" }, 503, headers);
    const { error: auditError } = await service.from("app_connection_audit").insert({
      connection_id: existing.id, actor_user_id: authData.user.id,
      action: "revoked", provider_code: existing.provider_code,
    });
    if (auditError) return json({ error: "Revoked, but audit write failed; investigate immediately" }, 503, headers);
    return json({ success: true, connection_id: existing.id, status: "revoked" }, 200, headers);
  }

  if (body.action !== "connect" || typeof body.provider_code !== "string" ||
      typeof body.display_name !== "string" || !body.credential ||
      typeof body.credential !== "object" || Array.isArray(body.credential)) {
    return json({ error: "connect requires provider_code, display_name and credential object" }, 400, headers);
  }
  if (!PROVIDERS.has(body.provider_code)) return json({ error: "Provider is not allowlisted" }, 400, headers);
  if (body.display_name.trim().length < 2 || body.display_name.trim().length > 100) {
    return json({ error: "display_name must be 2-100 characters" }, 400, headers);
  }
  const serialized = JSON.stringify(body.credential);
  if (serialized.length > 16000) return json({ error: "Credential payload exceeds 16 KB" }, 413, headers);

  let encrypted: { ciphertext: string; iv: string };
  try { encrypted = await encryptCredential(body.credential); }
  catch { return json({ error: "Server-side credential encryption is not configured correctly" }, 503, headers); }

  const { data: connection, error: createError } = await service.from("app_connections").insert({
    provider_code: body.provider_code, display_name: body.display_name.trim(),
    created_by: authData.user.id, status: "connected",
  }).select("id,provider_code,display_name,status,created_at").single();
  if (createError || !connection) return json({ error: "Connection record could not be created" }, 503, headers);

  const { error: credentialError } = await service.schema("mwvip_private").from("app_connection_credentials").insert({
    connection_id: connection.id, ciphertext: encrypted.ciphertext, iv: encrypted.iv, key_version: 1,
  });
  if (credentialError) {
    await service.from("app_connections").delete().eq("id", connection.id);
    return json({ error: "Encrypted credential storage failed; no connection was retained" }, 503, headers);
  }
  const { error: auditError } = await service.from("app_connection_audit").insert({
    connection_id: connection.id, actor_user_id: authData.user.id,
    action: "connected", provider_code: connection.provider_code,
  });
  if (auditError) {
    await service.from("app_connection_credentials").delete().eq("connection_id", connection.id);
    await service.from("app_connections").delete().eq("id", connection.id);
    return json({ error: "Audit write failed; connection was rolled back" }, 503, headers);
  }
  return json({ success: true, connection }, 201, headers);
});
