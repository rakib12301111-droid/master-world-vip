import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const read = (p) => readFileSync(new URL(p, import.meta.url), "utf8");
const migration = read("../supabase/migrations/20261130120000_secure_role_auth_foundation.sql");
const gate = read("../supabase/functions/role-gate/index.ts");
const config = read("../app/shared/config.js");
const auth = read("../app/shared/auth.js");
const recovery = read("../app/shared/password-recovery.js");
const update = read("../app/shared/password-update.js");

assert.match(migration, /create table if not exists public\.user_roles/i);
assert.match(migration, /enable row level security/i);
assert.match(migration, /force row level security/i);
assert.match(migration, /revoke all on public\.user_roles from public, anon, authenticated/i);
assert.match(migration, /grant all on public\.user_roles to service_role/i);

assert.match(gate, /auth\.getUser\(token\)/);
assert.match(gate, /SUPABASE_SERVICE_ROLE_KEY/);
assert.match(gate, /\.eq\("user_id", userData\.user\.id\)/);
assert.match(gate, /\["OWNER", "ADMIN", "MEMBER"\]/);
assert.match(gate, /allowedOrigin = "https:\/\/rakib12301111-droid\.github\.io"/);

assert.match(config, /authReleaseEnabled: false/);
assert.doesNotMatch(config, /(?:service_role|serviceRole)\\s*[:=]/i);
assert.match(auth, /gate\?\.role !== role/);
assert.match(auth, /await client\.auth\.signOut\(\)/);
assert.match(recovery, /resetPasswordForEmail/);
assert.match(recovery, /password-update\.html/);
assert.match(update, /auth\.updateUser\(\{ password \}\)/);
assert.match(update, /password\.length < 12/);

const rolePages = [
  ["../app/owner/index.html", "OWNER", "r94043908@gmail.com"],
  ["../app/admin/index.html", "ADMIN", "rakib12301111@gmail.com"],
  ["../app/member/index.html", "MEMBER", "r01609066610@gmail.com"],
];
for (const [path, role, email] of rolePages) {
  const html = read(path);
  assert.ok(html.includes(`data-expected-role="${role}"`), `${role} expected-role binding missing`);
  assert.ok(html.includes(`value="${email}"`), `${role} email mapping mismatch`);
  assert.match(html, /type="submit" disabled/, `${role} login must remain disabled`);
  assert.match(html, /data-auth-status/, `${role} status region missing`);
}
const recoveryPage = read("../app/auth/password-recovery.html");
assert.match(recoveryPage, /type="submit" disabled/);
const updatePage = read("../app/auth/password-update.html");
assert.match(updatePage, /type="submit" disabled/);

console.log("PASS: Auth source safety checks. This is static source validation only; it does not connect to Supabase or prove live login.");
