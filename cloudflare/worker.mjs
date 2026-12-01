const SERVICE = "MASTER WORLD VIP API";
const API_PREFIX = "/api/v1";

function json(data, status = 200, headers = {}) {
  return new Response(JSON.stringify(data), {
    status,
    headers: { "content-type": "application/json; charset=utf-8", "cache-control": "no-store", ...headers },
  });
}

function allowedOrigins(env) {
  return String(env.APP_ALLOWED_ORIGINS || "")
    .split(",")
    .map((value) => value.trim())
    .filter(Boolean);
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
  } catch {
    return null;
  }
}

async function checkSupabaseSession(request, env) {
  const baseUrl = safeSupabaseUrl(env.SUPABASE_URL);
  const anonKey = env.SUPABASE_ANON_KEY;
  const authorization = request.headers.get("Authorization") || "";
  if (!baseUrl || !anonKey) {
    return json({ error: "AUTH_PROVIDER_NOT_CONFIGURED" }, 503);
  }
  if (!/^Bearer\s+\S+$/i.test(authorization)) {
    return json({ error: "AUTHENTICATION_REQUIRED" }, 401);
  }

  try {
    const response = await fetch(new URL("/auth/v1/user", baseUrl), {
      method: "GET",
      headers: { apikey: anonKey, authorization },
      signal: AbortSignal.timeout(8000),
    });
    if (!response.ok) return json({ error: "INVALID_OR_EXPIRED_SESSION" }, 401);
    const user = await response.json();
    if (!user || typeof user.id !== "string") {
      return json({ error: "INVALID_AUTH_PROVIDER_RESPONSE" }, 502);
    }
    // Identity is verified by Supabase Auth. OWNER/ADMIN/MEMBER authorization
    // must be checked separately against the fresh project's server-side role model.
    return json({ authenticated: true, user_id: user.id, role_verified: false });
  } catch {
    return json({ error: "AUTH_PROVIDER_UNAVAILABLE" }, 502);
  }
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
    if (request.method === "GET" && url.pathname === "/health") {
      return json({ service: SERVICE, status: "ok" }, 200, headers);
    }

    if (request.method === "GET" && url.pathname === `${API_PREFIX}/status`) {
      return json({
        service: SERVICE,
        status: "scaffold",
        integrations: {
          supabase: Boolean(safeSupabaseUrl(env.SUPABASE_URL) && env.SUPABASE_ANON_KEY),
          github: false,
          gitlab: false,
          vercel: false,
          replit: false,
          sslcommerz: false,
          bkash: false,
          nagad: false,
          google_adsense: false,
        },
        note: "Configured credentials are not proof of a successful live integration.",
      }, 200, headers);
    }

    if (request.method === "GET" && url.pathname === `${API_PREFIX}/auth/session-check`) {
      const response = await checkSupabaseSession(request, env);
      const merged = new Headers(response.headers);
      for (const [key, value] of Object.entries(headers)) merged.set(key, value);
      return new Response(response.body, { status: response.status, headers: merged });
    }

    if (!url.pathname.startsWith(API_PREFIX)) {
      return json({ error: "NOT_FOUND" }, 404, headers);
    }
    return json({ error: "ENDPOINT_NOT_IMPLEMENTED" }, 501, headers);
  },
};
