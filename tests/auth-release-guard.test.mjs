import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(path, import.meta.url), "utf8");

test("production login remains explicitly locked", async () => {
  const config = await read("../app/shared/config.js");
  assert.match(config, /anonKey:\s*"(?:sb_publishable_[A-Za-z0-9_-]+)?"/);
  assert.doesNotMatch(config, /service_role|sb_secret_/i);
  assert.match(config, /authReleaseEnabled:\s*false/);
});

test("browser authentication refuses release without explicit configuration", async () => {
  const auth = await read("../app/shared/auth.js");
  assert.match(auth, /config\.authReleaseEnabled === true && config\.url && config\.anonKey/);
  assert.match(auth, /Authentication/);
  assert.match(auth, /catch\s*\{/);
  assert.match(auth, /await client\.auth\.signOut\(\)/);
  assert.match(auth, /gate\?\.role !== role/);
  assert.match(auth, /gate\?\.user_id !== data\.user\.id/);
  assert.doesNotMatch(auth, /service_role|SUPABASE_SERVICE_ROLE_KEY/i);
});

test("member login is localized, role-pinned, and remains gated", async () => {
  const page = await read("../app/member/index.html");
  assert.match(page, /<html lang="bn">/);
  assert.match(page, /data-expected-role="MEMBER"/);
  assert.match(page, /type="submit" disabled/);
  assert.match(page, /password-recovery\.html/);
  assert.match(page, /OWNER-এর অনুমোদিত আমন্ত্রণ/);
  assert.doesNotMatch(page, /data-expected-role="ADMIN"|data-expected-role="OWNER"/);
});

test("role gate validates the bearer token with Supabase Auth before role lookup", async () => {
  const gate = await read("../supabase/functions/role-gate/index.ts");
  assert.match(gate, /Authorization/);
  assert.match(gate, /authClient\.auth\.getUser\(token\)/);
  assert.match(gate, /\.from\("user_roles"\)/);
  assert.match(gate, /\[\s*"OWNER"\s*,\s*"ADMIN"\s*,\s*"MEMBER"\s*\]/);
  assert.match(gate, /roleRow\.role/);
  assert.match(gate, /admin_permission_scopes/);
  assert.match(gate, /permission_scopes:\s*permissionScopes/);
  assert.match(gate, /ADMIN permission verification failed/);
});

test("dashboard checks session and exact expected role before showing workspace", async () => {
  const dashboard = await read("../app/shared/dashboard.js");
  assert.match(dashboard, /auth\.getSession\(\)/);
  assert.match(dashboard, /gate\?\.role !== expectedRole/);
  assert.match(dashboard, /auth\.signOut\(\)/);
  assert.match(dashboard, /permissionScopes\.includes\(requiredScope\)/);
  assert.match(dashboard, /card\.hidden = !allowed/);
  assert.match(dashboard, /no module scopes have been granted by OWNER yet/);
});
