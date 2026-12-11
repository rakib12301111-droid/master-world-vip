import test from "node:test";
import assert from "node:assert/strict";
import { readFile } from "node:fs/promises";

const read = (path) => readFile(new URL(path, import.meta.url), "utf8");

test("production login is fail-closed and contains no privileged credential", async () => {
  const config = await read("../app/shared/config.js");
  const auth = await read("../app/shared/auth.js");
  assert.match(config, /anonKey:\s*"(?:sb_publishable_[A-Za-z0-9_-]+)?"/);
  assert.doesNotMatch(config, /service_role|sb_secret_/i);
  assert.match(auth, /let authReleaseEnabled = false/);
  assert.match(auth, /\/functions\/v1\/auth-release-status/);
  assert.match(auth, /result\?\.authReleaseEnabled === true/);
  assert.match(auth, /if \(!\(await refreshAuthRelease\(\)\)\)/);
  assert.doesNotMatch(auth, /service_role|SUPABASE_SERVICE_ROLE_KEY/i);
});

test("browser authentication refuses release when server status is missing or unavailable", async () => {
  const auth = await read("../app/shared/auth.js");
  assert.match(auth, /authReleaseEnabled = false/);
  assert.match(auth, /if \(submit\) submit\.disabled = true/);
  assert.match(auth, /cache: "no-store"/);
  assert.match(auth, /response\.ok && result\?\.authReleaseEnabled === true/);
  assert.match(auth, /catch \{\s*authReleaseEnabled = false;/);
});

test("OWNER and ADMIN email inputs require explicit unlock to avoid saved-account autofill", async () => {
  const owner = await read("../app/owner/index.html");
  const admin = await read("../app/admin/index.html");
  const auth = await read("../app/shared/auth.js");
  for (const [role, html] of [["OWNER", owner], ["ADMIN", admin]]) {
    assert.match(html, /autocomplete="off" readonly/);
    assert.match(html, /data-enable-email/);
    assert.match(html, new RegExp("Registered " + role + " email:"));
    assert.doesNotMatch(html, /name="email"[^>]*value=/);
  }
  assert.match(auth, /emailInput\.readOnly = true/);
  assert.match(auth, /enableEmail\.addEventListener\("click"/);
  assert.match(auth, /emailInput\.readOnly = false/);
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
