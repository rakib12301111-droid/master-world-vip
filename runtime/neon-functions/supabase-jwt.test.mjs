import test from "node:test";
import assert from "node:assert/strict";
import { generateKeyPairSync, sign } from "node:crypto";
import { verifySupabaseAccessToken, clearJwksCacheForTests } from "./supabase-jwt.mjs";

const projectRef = "awatzrapqrteybgspqlq";
const supabaseUrl = `https://${projectRef}.supabase.co`;
const subject = "e82dfcac-a59d-4d8d-890f-47f9c78a8d84";
const { publicKey, privateKey } = generateKeyPairSync("rsa", { modulusLength: 2048 });
const jwk = { ...publicKey.export({ format: "jwk" }), kid: "staging-test-key", alg: "RS256", use: "sig" };
const now = 1_800_000_000_000;
const b64 = (value) => Buffer.from(JSON.stringify(value)).toString("base64url");
function token(overrides = {}, signingKey = privateKey, alg = "RS256") {
  const header = b64({ alg, kid: "staging-test-key", typ: "JWT" });
  const claims = b64({ iss: `${supabaseUrl}/auth/v1`, aud: "authenticated", exp: now / 1000 + 300, iat: now / 1000, sub: subject, role: "authenticated", ...overrides });
  const input = `${header}.${claims}`;
  return `${input}.${sign("RSA-SHA256", Buffer.from(input), signingKey).toString("base64url")}`;
}
const fetchImpl = async (url) => {
  assert.equal(url, `${supabaseUrl}/auth/v1/.well-known/jwks.json`);
  return { ok: true, json: async () => ({ keys: [jwk] }) };
};

test("accepts a valid token from the pinned Staging issuer", async () => {
  clearJwksCacheForTests();
  const result = await verifySupabaseAccessToken(token(), { supabaseUrl, expectedProjectRef: projectRef, fetchImpl, now });
  assert.equal(result.subject, subject);
  assert.equal(result.role, "authenticated");
});

for (const [name, claims] of [
  ["expired token", { exp: now / 1000 - 1 }],
  ["wrong issuer", { iss: "https://attacker.supabase.co/auth/v1" }],
  ["wrong audience", { aud: "service_role" }],
  ["missing subject", { sub: "not-a-uuid" }],
  ["untrusted role", { role: "service_role" }],
  ["not active", { nbf: now / 1000 + 30 }],
]) {
  test(`rejects ${name}`, async () => {
    clearJwksCacheForTests();
    await assert.rejects(() => verifySupabaseAccessToken(token(claims), { supabaseUrl, expectedProjectRef: projectRef, fetchImpl, now }));
  });
}

test("rejects a token from Production project", async () => {
  await assert.rejects(() => verifySupabaseAccessToken(token(), {
    supabaseUrl: "https://lztbbrzeuyjkuiyzrsxp.supabase.co",
    expectedProjectRef: "lztbbrzeuyjkuiyzrsxp", fetchImpl, now,
  }));
});

test("rejects a forged signature", async () => {
  clearJwksCacheForTests();
  const forged = generateKeyPairSync("rsa", { modulusLength: 2048 }).privateKey;
  await assert.rejects(() => verifySupabaseAccessToken(token({}, forged), { supabaseUrl, expectedProjectRef: projectRef, fetchImpl, now }), /signature/);
});

test("rejects unsupported HMAC algorithm", async () => {
  const header = b64({ alg: "HS256", kid: "staging-test-key" });
  const claims = b64({ iss: `${supabaseUrl}/auth/v1`, aud: "authenticated", exp: now / 1000 + 300, sub: subject, role: "authenticated" });
  await assert.rejects(() => verifySupabaseAccessToken(`${header}.${claims}.ZmFrZQ`, { supabaseUrl, expectedProjectRef: projectRef, fetchImpl, now }), /algorithm/);
});

test("accepts an ES256 token and converts the JOSE raw signature correctly", async () => {
  clearJwksCacheForTests();
  const { publicKey: ecPublic, privateKey: ecPrivate } = generateKeyPairSync("ec", { namedCurve: "prime256v1" });
  const ecJwk = { ...ecPublic.export({ format: "jwk" }), kid: "staging-es256-key", alg: "ES256", use: "sig" };
  const header = b64({ alg: "ES256", kid: "staging-es256-key", typ: "JWT" });
  const claims = b64({ iss: `${supabaseUrl}/auth/v1`, aud: "authenticated", exp: now / 1000 + 300, iat: now / 1000, sub: subject, role: "authenticated" });
  const input = `${header}.${claims}`;
  const signature = sign("sha256", Buffer.from(input), { key: ecPrivate, dsaEncoding: "ieee-p1363" }).toString("base64url");
  const fetchEc = async () => ({ ok: true, json: async () => ({ keys: [ecJwk] }) });
  const result = await verifySupabaseAccessToken(`${input}.${signature}`, { supabaseUrl, expectedProjectRef: projectRef, fetchImpl: fetchEc, now });
  assert.equal(result.subject, subject);
});
