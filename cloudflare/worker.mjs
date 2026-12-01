const SERVICE = "MASTER WORLD VIP API";
const API_PREFIX = "/api/v1";

function json(data, status = 200, headers = {}) {
  return new Response(JSON.stringify(data), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...headers },
  });
}
function allowedOrigins(env) {
  return String(env.APP_ALLOWED_ORIGINS || "").split(",").map((value) => value.trim()).filter(Boolean);
}
function corsHeaders(request, env) {
  const origin = request.headers.get("Origin");
  if (!origin) return {};
  if (!allowedOrigins(env).includes(origin)) return null;
  return {
    "access-control-allow-origin": origin,
    "access-control-allow-methods": "GET, OPTIONS",
    "access-control-allow-headers": "authorization, content-type",
    "access-control-max-age": "600",
    "vary": "Origin",
  };
}
function safeSupabaseUrl(value) {
  if (!value) return null;
  try {
    const url = new URL(value);
    if (url.protocol !== "https:" || url.username || url.password) return null;
    return url.origin;
  } catch { return null; }
}
function publishableKey(env) { return env.SUPABASE_PUBLISHABLE_KEY || env.SUPABASE_ANON_KEY || null; }
function secretKey(env) { return env.SUPABASE_SECRET_KEY || env.SUPABASE_SERVICE_ROLE_KEY || null; }
function bearerToken(request) {
  const authorization = request.headers.get("Authorization") || "";
  return /^Bearer\s+\S+$/i.test(authorization) ? authorization : null;
}
async function getAuthenticatedUser(request, baseUrl, key) {
  const authorization = bearerToken(request);
  if (!authorization) return { response: json({ error: "AUTHENTICATION_REQUIRED" }, 401) };
  try {
    const response = await fetch(new URL("/auth/v1/user", baseUrl), {
      method: "GET", headers: { apikey: key, authorization }, signal: AbortSignal.timeout(8000),
    });
    if (!response.ok) return { response: json({ error: "INVALID_OR_EXPIRED_SESSION" }, 401) };
    const user = await response.json();
    if (!user || typeof user.id !== "string") return { response: json({ error: "INVALID_AUTH_PROVIDER_RESPONSE" }, 502) };
    return { user };
  } catch { return { response: json({ error: "AUTH_PROVIDER_UNAVAILABLE" }, 502) }; }
}
async function checkSupabaseSession(request, env) {
  const baseUrl = safeSupabaseUrl(env.SUPABASE_URL);
  const key = publishableKey(env);
  if (!baseUrl || !key) return json({ error: "AUTH_PROVIDER_NOT_CONFIGURED" }, 503);
  const result = await getAuthenticatedUser(request, baseUrl, key);
  if (result.response) return result.response;
  return json({ authenticated: true, user_id: result.user.id, role_verified: false });
}
async function checkSupabaseRole(request, env) {
  const baseUrl = safeSupabaseUrl(env.SUPABASE_URL);
  const publicKey = publishableKey(env);
  const privilegedKey = secretKey(env);
  if (!baseUrl || !publicKey || !privilegedKey) return json({ error: "ROLE_AUTHORIZATION_NOT_CONFIGURED" }, 503);
  const authResult = await getAuthenticatedUser(request, baseUrl, publicKey);
  if (authResult.response) return authResult.response;
  try {
    const roleUrl = new URL("/rest/v1/user_roles", baseUrl);
    roleUrl.searchParams.set("select", "role");
    roleUrl.searchParams.set("user_id", "eq." + authResult.user.id);
    roleUrl.searchParams.set("limit", "2");
    const response = await fetch(roleUrl, {
      method: "GET", headers: { apikey: privilegedKey, accept: "application/json" },
      signal: AbortSignal.timeout(8000),
    });
    if (!response.ok) return json({ error: "ROLE_LOOKUP_FAILED" }, 502);
    const rows = await response.json();
    if (!Array.isArray(rows)) return json({ error: "INVALID_ROLE_PROVIDER_RESPONSE" }, 502);
    if (rows.length === 0) return json({ error: "NO_AUTHORIZED_APPLICATION_ROLE" }, 403);
    if (rows.length !== 1) return json({ error: "AMBIGUOUS_ROLE_MAPPING" }, 409);
    const role = rows[0]?.role;
    if (!["OWNER", "ADMIN", "MEMBER"].includes(role)) return json({ error: "NO_AUTHORIZED_APPLICATION_ROLE" }, 403);
    return json({ authenticated: true, authorized: true, user_id: authResult.user.id, role });
  } catch { return json({ error: "ROLE_PROVIDER_UNAVAILABLE" }, 502); }
}
export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    const cors = corsHeaders(request, env);
    if (cors === null) return json({ error: "ORIGIN_NOT_ALLOWED" }, 403);
    if (request.method === "OPTIONS") {
      if (!request.headers.get("Origin")) return new Response(null, { status: 204 });
      return new Response(null, { status: 204, headers: cors || {} });
    }
    const headers = cors || {};
    if (request.method === "GET" && url.pathname === "/health") return json({ service: SERVICE, status: "ok" }, 200, headers);
    if (request.method === "GET" && url.pathname === API_PREFIX + "/status") {
      return json({
        service: SERVICE, status: "scaffold",
        integrations: {
          supabase: Boolean(safeSupabaseUrl(env.SUPABASE_URL) && publishableKey(env)),
          role_authorization_configured: Boolean(safeSupabaseUrl(env.SUPABASE_URL) && publishableKey(env) && secretKey(env)),
          github: false, gitlab: false, vercel: false, replit: false,
          sslcommerz: false, bkash: false, nagad: false, google_adsense: false,
        },
        note: "Configured credentials are not proof of a successful live integration.",
      }, 200, headers);
    }
    if (request.method === "GET" && url.pathname === API_PREFIX + "/auth/session-check") {
      const response = await checkSupabaseSession(request, env);
      const merged = new Headers(response.headers);
      for (const [key, value] of Object.entries(headers)) merged.set(key, value);
      return new Response(response.body, { status: response.status, headers: merged });
    }
    if (request.method === "GET" && url.pathname === API_PREFIX + "/auth/role-check") {
      const response = await checkSupabaseRole(request, env);
      const merged = new Headers(response.headers);
      for (const [key, value] of Object.entries(headers)) merged.set(key, value);
      return new Response(response.body, { status: response.status, headers: merged });
    }
    if (!url.pathname.startsWith(API_PREFIX)) return json({ error: "NOT_FOUND" }, 404, headers);
    return json({ error: "ENDPOINT_NOT_IMPLEMENTED" }, 501, headers);
  },
};
