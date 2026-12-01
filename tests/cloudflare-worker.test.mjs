import test from "node:test";
import assert from "node:assert/strict";
import worker from "../cloudflare/worker.mjs";

const env = {
  APP_ALLOWED_ORIGINS: "https://example.test",
  SUPABASE_URL: "https://project.supabase.co",
  SUPABASE_ANON_KEY: "public-test-key",
};

test("health endpoint returns a no-store liveness response", async () => {
  const response = await worker.fetch(new Request("https://worker.test/health"), env);
  assert.equal(response.status, 200);
  assert.equal(response.headers.get("cache-control"), "no-store");
  assert.deepEqual(await response.json(), { service: "MASTER WORLD VIP API", status: "ok" });
});

test("disallowed browser origins are rejected", async () => {
  const request = new Request("https://worker.test/api/v1/status", {
    headers: { Origin: "https://attacker.test" },
  });
  const response = await worker.fetch(request, env);
  assert.equal(response.status, 403);
});

test("status reports configuration, not verified integration", async () => {
  const request = new Request("https://worker.test/api/v1/status", {
    headers: { Origin: "https://example.test" },
  });
  const response = await worker.fetch(request, env);
  const body = await response.json();
  assert.equal(response.status, 200);
  assert.equal(body.integrations.supabase, true);
  assert.equal(body.integrations.github, false);
  assert.match(body.note, /not proof/i);
  assert.equal(response.headers.get("access-control-allow-origin"), "https://example.test");
});

test("session check fails closed without a bearer token", async () => {
  const response = await worker.fetch(
    new Request("https://worker.test/api/v1/auth/session-check"),
    env,
  );
  assert.equal(response.status, 401);
  assert.deepEqual(await response.json(), { error: "AUTHENTICATION_REQUIRED" });
});

test("unknown API endpoints are not proxied", async () => {
  const response = await worker.fetch(new Request("https://worker.test/api/v1/admin"), env);
  assert.equal(response.status, 501);
  assert.deepEqual(await response.json(), { error: "ENDPOINT_NOT_IMPLEMENTED" });
});

test("session check verifies the Supabase user without leaking profile fields", async (t) => {
  const originalFetch = globalThis.fetch;
  t.after(() => { globalThis.fetch = originalFetch; });
  let calledUrl = "";
  globalThis.fetch = async (url, options) => {
    calledUrl = String(url);
    assert.equal(options.headers.apikey, "public-test-key");
    assert.equal(options.headers.authorization, "Bearer valid-test-token");
    return new Response(JSON.stringify({ id: "user-123", email: "private@example.test" }), {
      status: 200,
      headers: { "content-type": "application/json" },
    });
  };

  const response = await worker.fetch(new Request("https://worker.test/api/v1/auth/session-check", {
    headers: { Authorization: "Bearer valid-test-token" },
  }), env);
  const body = await response.json();
  assert.equal(response.status, 200);
  assert.equal(calledUrl, "https://project.supabase.co/auth/v1/user");
  assert.deepEqual(body, { authenticated: true, user_id: "user-123", role_verified: false });
  assert.equal(JSON.stringify(body).includes("private@example.test"), false);
});
