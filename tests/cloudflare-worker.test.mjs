import test from "node:test";
import assert from "node:assert/strict";
import worker from "../cloudflare/worker.mjs";
const env = {
  APP_ALLOWED_ORIGINS: "https://example.test",
  SUPABASE_URL: "https://project.supabase.co",
  SUPABASE_PUBLISHABLE_KEY: "public-test-key",
  SUPABASE_SECRET_KEY: "server-only-test-key",
};
test("health endpoint returns a no-store liveness response", async () => {
  const response = await worker.fetch(new Request("https://worker.test/health"), env);
  assert.equal(response.status, 200);
  assert.equal(response.headers.get("cache-control"), "no-store");
  assert.deepEqual(await response.json(), { service: "MASTER WORLD VIP API", status: "ok" });
});
test("disallowed browser origins are rejected", async () => {
  const response = await worker.fetch(new Request("https://worker.test/api/v1/status", { headers: { Origin: "https://attacker.test" } }), env);
  assert.equal(response.status, 403);
});
test("status reports configuration, not verified integration", async () => {
  const response = await worker.fetch(new Request("https://worker.test/api/v1/status", { headers: { Origin: "https://example.test" } }), env);
  const body = await response.json();
  assert.equal(response.status, 200);
  assert.equal(body.integrations.supabase, true);
  assert.equal(body.integrations.role_authorization_configured, true);
  assert.equal(body.integrations.github, false);
  assert.match(body.note, /not proof/i);
  assert.equal(response.headers.get("access-control-allow-origin"), "https://example.test");
});
test("session check fails closed without a bearer token", async () => {
  const response = await worker.fetch(new Request("https://worker.test/api/v1/auth/session-check"), env);
  assert.equal(response.status, 401);
  assert.deepEqual(await response.json(), { error: "AUTHENTICATION_REQUIRED" });
});
test("unknown API endpoints are not proxied", async () => {
  const response = await worker.fetch(new Request("https://worker.test/api/v1/admin"), env);
  assert.equal(response.status, 501);
  assert.deepEqual(await response.json(), { error: "ENDPOINT_NOT_IMPLEMENTED" });
});
test("session check verifies Supabase user without leaking profile fields", async (t) => {
  const originalFetch = globalThis.fetch; t.after(() => { globalThis.fetch = originalFetch; });
  let calledUrl = "";
  globalThis.fetch = async (url, options) => {
    calledUrl = String(url);
    assert.equal(options.headers.apikey, "public-test-key");
    assert.equal(options.headers.authorization, "Bearer valid-test-token");
    return new Response(JSON.stringify({ id: "user-123", email: "private@example.test" }), { status: 200 });
  };
  const response = await worker.fetch(new Request("https://worker.test/api/v1/auth/session-check", { headers: { Authorization: "Bearer valid-test-token" } }), env);
  const body = await response.json();
  assert.equal(response.status, 200);
  assert.equal(calledUrl, "https://project.supabase.co/auth/v1/user");
  assert.deepEqual(body, { authenticated: true, user_id: "user-123", role_verified: false });
  assert.equal(JSON.stringify(body).includes("private@example.test"), false);
});
test("role check verifies OWNER server-side and never returns secret key", async (t) => {
  const originalFetch = globalThis.fetch; t.after(() => { globalThis.fetch = originalFetch; });
  const calls = [];
  globalThis.fetch = async (url, options) => {
    calls.push({ url: String(url), options });
    if (String(url).endsWith("/auth/v1/user")) {
      assert.equal(options.headers.apikey, "public-test-key");
      assert.equal(options.headers.authorization, "Bearer valid-test-token");
      return new Response(JSON.stringify({ id: "owner-uuid", email: "private@example.test" }), { status: 200 });
    }
    assert.equal(options.headers.apikey, "server-only-test-key");
    assert.equal(options.headers.authorization, undefined);
    return new Response(JSON.stringify([{ role: "OWNER" }]), { status: 200 });
  };
  const response = await worker.fetch(new Request("https://worker.test/api/v1/auth/role-check", { headers: { Authorization: "Bearer valid-test-token" } }), env);
  const body = await response.json();
  assert.equal(response.status, 200);
  assert.deepEqual(body, { authenticated: true, authorized: true, user_id: "owner-uuid", role: "OWNER" });
  assert.equal(calls.length, 2);
  assert.match(calls[1].url, /user_id=eq\.owner-uuid/);
  assert.equal(JSON.stringify(body).includes("server-only-test-key"), false);
  assert.equal(JSON.stringify(body).includes("private@example.test"), false);
});
test("role check rejects a user with no role mapping", async (t) => {
  const originalFetch = globalThis.fetch; t.after(() => { globalThis.fetch = originalFetch; });
  globalThis.fetch = async (url) => String(url).endsWith("/auth/v1/user")
    ? new Response(JSON.stringify({ id: "member-uuid" }), { status: 200 })
    : new Response("[]", { status: 200 });
  const response = await worker.fetch(new Request("https://worker.test/api/v1/auth/role-check", { headers: { Authorization: "Bearer valid-test-token" } }), env);
  assert.equal(response.status, 403);
  assert.deepEqual(await response.json(), { error: "NO_AUTHORIZED_APPLICATION_ROLE" });
});
test("role check rejects unknown roles and ambiguous mappings", async (t) => {
  const originalFetch = globalThis.fetch; t.after(() => { globalThis.fetch = originalFetch; });
  let rows = [{ role: "SUPERADMIN" }];
  globalThis.fetch = async (url) => String(url).endsWith("/auth/v1/user")
    ? new Response(JSON.stringify({ id: "user-uuid" }), { status: 200 })
    : new Response(JSON.stringify(rows), { status: 200 });
  let response = await worker.fetch(new Request("https://worker.test/api/v1/auth/role-check", { headers: { Authorization: "Bearer valid-test-token" } }), env);
  assert.equal(response.status, 403);
  rows = [{ role: "OWNER" }, { role: "MEMBER" }];
  response = await worker.fetch(new Request("https://worker.test/api/v1/auth/role-check", { headers: { Authorization: "Bearer valid-test-token" } }), env);
  assert.equal(response.status, 409);
  assert.deepEqual(await response.json(), { error: "AMBIGUOUS_ROLE_MAPPING" });
});
test("role check remains disabled without server-side secret key", async () => {
  const { SUPABASE_SECRET_KEY, ...unsafeEnv } = env;
  const response = await worker.fetch(new Request("https://worker.test/api/v1/auth/role-check", { headers: { Authorization: "Bearer valid-test-token" } }), unsafeEnv);
  assert.equal(response.status, 503);
  assert.deepEqual(await response.json(), { error: "ROLE_AUTHORIZATION_NOT_CONFIGURED" });
});
