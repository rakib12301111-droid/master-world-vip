import { createPublicKey, verify as verifySignature } from "node:crypto";

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
const JWKS_CACHE = new Map();

function decodePart(value, label) {
  try {
    const parsed = JSON.parse(Buffer.from(value, "base64url").toString("utf8"));
    if (!parsed || typeof parsed !== "object" || Array.isArray(parsed)) throw new Error();
    return parsed;
  } catch {
    throw new Error(`JWT ${label} is malformed`);
  }
}

function rawEcdsaToDer(raw) {
  if (raw.length !== 64) throw new Error("Invalid ES256 signature length");
  const integer = (bytes) => {
    let i = 0;
    while (i < bytes.length - 1 && bytes[i] === 0) i++;
    let value = Buffer.from(bytes.subarray(i));
    if (value[0] & 0x80) value = Buffer.concat([Buffer.from([0]), value]);
    return Buffer.concat([Buffer.from([0x02, value.length]), value]);
  };
  const r = integer(raw.subarray(0, 32));
  const s = integer(raw.subarray(32));
  const body = Buffer.concat([r, s]);
  return Buffer.concat([Buffer.from([0x30, body.length]), body]);
}

async function getJwks(jwksUrl, fetchImpl, nowMs) {
  const cached = JWKS_CACHE.get(jwksUrl);
  if (cached && cached.expiresAt > nowMs) return cached.keys;
  const response = await fetchImpl(jwksUrl, { method: "GET", redirect: "error", signal: AbortSignal.timeout(8000) });
  if (!response.ok) throw new Error("Supabase JWKS endpoint returned a non-success response");
  const body = await response.json();
  if (!body || !Array.isArray(body.keys) || body.keys.length === 0) throw new Error("Supabase JWKS contains no signing keys");
  const keys = body.keys.filter((key) =>
    key && typeof key.kid === "string" && key.use !== "enc" &&
    ["RS256", "ES256"].includes(key.alg) && key.kty === (key.alg === "RS256" ? "RSA" : "EC")
  );
  if (keys.length === 0) throw new Error("Supabase JWKS has no supported signing key");
  JWKS_CACHE.set(jwksUrl, { keys, expiresAt: nowMs + 5 * 60 * 1000 });
  return keys;
}

/**
 * Verify a Supabase access token before any Neon query.
 * Only asymmetric RS256/ES256 keys published by the pinned Staging project's
 * JWKS are accepted. Caller-provided user IDs and user_metadata roles are ignored.
 */
export async function verifySupabaseAccessToken(token, {
  supabaseUrl,
  expectedProjectRef,
  audience = "authenticated",
  fetchImpl = fetch,
  now = Date.now(),
} = {}) {
  if (typeof supabaseUrl !== "string" || !/^https:\/\/[a-z0-9-]+\.supabase\.co\/?$/.test(supabaseUrl)) {
    throw new Error("A valid HTTPS Supabase project URL is required");
  }
  const normalizedUrl = supabaseUrl.replace(/\/$/, "");
  const projectRef = new URL(normalizedUrl).hostname.split(".")[0];
  if (!expectedProjectRef || projectRef !== expectedProjectRef || projectRef === "lztbbrzeuyjkuiyzrsxp") {
    throw new Error("Supabase project ref is not the explicitly allowed Staging project");
  }
  if (typeof token !== "string" || token.length > 16384) throw new Error("Bearer token is missing or too large");
  const parts = token.split(".");
  if (parts.length !== 3 || parts.some((part) => !part)) throw new Error("Bearer token is not a compact JWT");
  const header = decodePart(parts[0], "header");
  const claims = decodePart(parts[1], "claims");
  if (!["RS256", "ES256"].includes(header.alg) || typeof header.kid !== "string" || !header.kid) {
    throw new Error("JWT signing algorithm or key ID is not allowed");
  }
  if (header.typ && header.typ.toLowerCase() !== "jwt") throw new Error("JWT type is not allowed");

  const issuer = `${normalizedUrl}/auth/v1`;
  if (claims.iss !== issuer) throw new Error("JWT issuer mismatch");
  const aud = Array.isArray(claims.aud) ? claims.aud : [claims.aud];
  if (!aud.includes(audience)) throw new Error("JWT audience mismatch");
  const nowSeconds = Math.floor(now / 1000);
  if (!Number.isFinite(claims.exp) || claims.exp <= nowSeconds) throw new Error("JWT is expired or has no valid expiry");
  if (claims.nbf !== undefined && (!Number.isFinite(claims.nbf) || claims.nbf > nowSeconds)) throw new Error("JWT is not active yet");
  if (claims.iat !== undefined && (!Number.isFinite(claims.iat) || claims.iat > nowSeconds + 60)) throw new Error("JWT issued-at time is invalid");
  if (typeof claims.sub !== "string" || !UUID_RE.test(claims.sub)) throw new Error("JWT subject is not a valid Supabase user UUID");
  if (claims.role !== "authenticated") throw new Error("JWT role is not authenticated");

  const jwksUrl = `${issuer}/.well-known/jwks.json`;
  const keys = await getJwks(jwksUrl, fetchImpl, now);
  const jwk = keys.find((key) => key.kid === header.kid && key.alg === header.alg);
  if (!jwk) throw new Error("JWT key ID is not present in the pinned Supabase Staging JWKS");
  const keyObject = createPublicKey({ key: jwk, format: "jwk" });
  const signingInput = Buffer.from(`${parts[0]}.${parts[1]}`);
  const signature = Buffer.from(parts[2], "base64url");
  const valid = header.alg === "RS256"
    ? verifySignature("RSA-SHA256", signingInput, keyObject, signature)
    : verifySignature("sha256", signingInput, { key: keyObject, dsaEncoding: "der" }, rawEcdsaToDer(signature));
  if (!valid) throw new Error("JWT signature verification failed");

  return Object.freeze({ subject: claims.sub, issuer, audience, expiresAt: claims.exp, role: "authenticated" });
}

export function clearJwksCacheForTests() {
  JWKS_CACHE.clear();
}
