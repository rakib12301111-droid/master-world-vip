import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const read = (p) => readFileSync(new URL(p, import.meta.url), "utf8");
const migration = read("../supabase/migrations/20261130120000_secure_role_auth_foundation.sql");
const gate = read("../supabase/functions/role-gate/index.ts");
const releaseStatus = read("../supabase/functions/auth-release-status/index.ts");
const releaseMigration = read("../supabase/new-project-migrations/20261211202230_auth_release_control.sql");
const config = read("../app/shared/config.js");
const auth = read("../app/shared/auth.js");
const dashboard = read("../app/shared/dashboard.js");
const recovery = read("../app/shared/password-recovery.js");
const update = read("../app/shared/password-update.js");
const workEntitlements = read("../supabase/migrations/20261201090000_work_entitlement_foundation.sql");
const workAccessGate = read("../supabase/functions/work-access-gate/index.ts");
const protectedReleaseFunctions = [
  read("../supabase/functions/owner-admin-permissions/index.ts"),
  read("../supabase/functions/admin-order-review/index.ts"),
  workAccessGate,
  read("../supabase/functions/worker-claim/index.ts"),
  read("../supabase/functions/worker-job-action/index.ts"),
  read("../supabase/functions/customer-order-intake/index.ts"),
];
for (const source of protectedReleaseFunctions) {
  assert.match(source, /get_auth_release_enabled/);
  assert.match(source, /releaseEnabled !== true/);
  assert.match(source, /AUTH_RELEASE_DISABLED/);
  assert.match(source, /AUTH_RELEASE_CONTROL_UNAVAILABLE/);
}
const roleProvisionWorkflow = read("../.github/workflows/provision-new-supabase-role-accounts.yml");
assert.match(roleProvisionWorkflow, /NEW_APP_AUTH_REDIRECT_URL: \$\{\{ secrets\.NEW_APP_AUTH_REDIRECT_URL \}\}/);
assert.match(roleProvisionWorkflow, /NEW_APP_AUTH_REDIRECT_URL.*is missing/);
assert.match(roleProvisionWorkflow, /new app redirect must be an absolute HTTPS URL/);
assert.match(roleProvisionWorkflow, /refusing to send an invitation to the legacy Pages site or a local host/);
assert.match(roleProvisionWorkflow, /new app redirect must point to an app route/);
assert.match(roleProvisionWorkflow, /const redirectTo = process\.env\.NEW_APP_AUTH_REDIRECT_URL/);
assert.doesNotMatch(roleProvisionWorkflow, /const redirectTo = "https:\/\/rakib12301111-droid\.github\.io\/master-world-vip\//);


// Database role mapping must remain server-only. No client role read/write path.
assert.match(migration, /create table if not exists public\.user_roles/i);
assert.match(migration, /role text not null check \(role in \('OWNER','ADMIN','MEMBER'\)\)/i);
assert.match(migration, /enable row level security/i);
assert.match(migration, /force row level security/i);
assert.match(migration, /revoke all on public\.user_roles from public, anon, authenticated/i);
assert.match(migration, /grant all on public\.user_roles to service_role/i);
assert.doesNotMatch(migration, /create policy[\s\S]{0,240}on public\.user_roles/i);
assert.match(migration, /using \(user_id = \(select auth\.uid\(\)\)\)/i);
assert.match(migration, /with check \(user_id = \(select auth\.uid\(\)\)\)/i);
assert.match(migration, /references auth\.users\(id\) on delete cascade/i);

// Pin the Edge Function SDK to an exact reviewed release (no floating major).
assert.match(gate, /https:\/\/esm\.sh\/@supabase\/supabase-js@2\.120\.0/);
assert.doesNotMatch(gate, /supabase-js@2(?:["/]|$)/);

// Edge Function must authenticate caller first, then look up only that caller's role.
assert.match(gate, /auth\.getUser\(token\)/);
assert.match(gate, /SUPABASE_SERVICE_ROLE_KEY/);
assert.match(gate, /\.eq\("user_id", userData\.user\.id\)/);
assert.match(gate, /\["OWNER", "ADMIN", "MEMBER"\]/);
assert.match(gate, /Deno\.env\.get\("APP_AUTH_ALLOWED_ORIGIN"\)/);
assert.match(gate, /allowedOrigins\.has\(origin\)/);
assert.ok(gate.includes("https://master-world-vip-new.vercel.app"));
assert.match(gate, /get_auth_release_enabled/);
assert.match(gate, /releaseEnabled !== true/);
assert.match(gate, /AUTH_RELEASE_DISABLED/);
assert.match(gate, /AUTH_RELEASE_CONTROL_UNAVAILABLE/);
assert.ok(gate.indexOf("get_auth_release_enabled") < gate.indexOf("auth.getUser(token)"), "release control must be checked before JWT role access");
assert.doesNotMatch(gate, /rakib12301111-droid\.github\.io/);
assert.match(gate, /origin && !allowedOrigins\.has\(origin\)/);
assert.match(gate, /"Cache-Control": "no-store"/);
assert.doesNotMatch(gate, /Access-Control-Allow-Origin["']?\s*:\s*["']\*["']/i);
assert.ok(gate.indexOf("auth.getUser(token)") < gate.indexOf('.from("user_roles")'), "role lookup must happen after JWT validation");

// Browser bundle must never contain privileged credentials; release remains closed.
assert.match(config, /url: "https:\/\/arjgfuerunsxkonfkord\.supabase\.co"/);
assert.match(config, /anonKey: "(?:|sb_publishable_[A-Za-z0-9_-]+)"/);
assert.doesNotMatch(config, /authReleaseEnabled/);
assert.match(auth, /let authReleaseEnabled = false/);
assert.ok(auth.includes("/functions/v1/auth-release-status"));
assert.match(auth, /result\?\.authReleaseEnabled === true/);
assert.match(auth, /cache: "no-store"/);
assert.match(releaseStatus, /get_auth_release_enabled/);
assert.match(releaseStatus, /authReleaseEnabled: false/);
assert.match(releaseStatus, /status: 503/);
assert.match(releaseMigration, /auth_release_enabled boolean not null default false/);
assert.ok(releaseMigration.includes("revoke all on table mwvip_private.auth_release_control from public, anon, authenticated, service_role"));
assert.ok(releaseMigration.includes("revoke all on function public.get_auth_release_enabled() from public, anon, authenticated"));
assert.ok(releaseMigration.includes("grant execute on function public.get_auth_release_enabled() to service_role"));
assert.doesNotMatch(config, /(?:service_role|serviceRole)\s*[:=]/i);
for (const source of [auth, recovery, update]) {
  assert.doesNotMatch(source, /SUPABASE_SERVICE_ROLE_KEY|service_role_secret/i);
}
assert.match(auth, /gate\?\.role !== role/);
assert.match(auth, /gate\?\.user_id !== data\.user\.id/);
assert.match(auth, /await client\.auth\.signOut\(\)/);
assert.match(auth, /window\.location\.assign\("\.\/dashboard\.html"\)/);
assert.match(dashboard, /auth\.getSession\(\)/);
assert.match(dashboard, /functions\.invoke\("role-gate"/);
assert.match(dashboard, /gate\?\.role !== expectedRole/);
assert.match(dashboard, /gate\?\.user_id !== session\.user\.id/);
assert.match(dashboard, /auth\.signOut\(\)/);
assert.match(recovery, /resetPasswordForEmail/);
assert.match(recovery, /password-recovery\.html/);
assert.match(recovery, /event === "SIGNED_IN"/);
assert.match(update, /auth\.updateUser\(\{ password \}\)/);
assert.match(update, /password\.length < 12/);

const rolePages = [
  ["../app/owner/index.html", "OWNER"],
  ["../app/admin/index.html", "ADMIN"],
  ["../app/member/index.html", "MEMBER"],
];
for (const [path, role] of rolePages) {
  const html = read(path);
  assert.ok(html.includes('data-expected-role="' + role + '"'), role + " expected-role binding missing");
  assert.ok(!/name="email"[^>]*value=/.test(html), role + " login must not prefill a personal email");
  if (role === "OWNER" || role === "ADMIN") {
    assert.match(html, /autocomplete="off" readonly/, role + " email must not be browser-autofilled before explicit unlock");
    assert.match(html, /data-enable-email/, role + " email must require an explicit unlock action");
    assert.match(auth, /emailInput\.readOnly = true/);
    assert.match(auth, /enableEmail\.addEventListener\("click"/);
    assert.match(auth, /emailInput\.readOnly = false/);
  }
  assert.ok(html.includes('type="submit" disabled'), role + " login must remain disabled");
  assert.match(html, /data-auth-status/, role + " status region missing");
  const dashboardHtml = read(path.replace("/index.html", "/dashboard.html"));
  assert.ok(dashboardHtml.includes('data-expected-role="' + role + '"'), role + " dashboard role binding missing");
  assert.match(dashboardHtml, /data-dashboard-status/);
  assert.match(dashboardHtml, /data-sign-out/);
  assert.match(dashboardHtml, /Backend integration pending/);
}
const recoveryPage = read("../app/auth/password-recovery.html");
assert.ok(recoveryPage.includes('<form data-email-form>'), "confirmation and recovery email form must exist");
assert.ok(recoveryPage.includes('<button type="submit" name="action" value="confirm">'), "confirmation email action must be available");
assert.ok(recoveryPage.includes('data-new-password-form hidden'), "password setup form must remain hidden until a valid session exists");
const updatePage = read("../app/auth/password-update.html");
assert.ok(updatePage.includes('type="submit" disabled'), "password update submit must remain disabled");

// Auto Work entitlement must be server-owned and fail closed until owner configuration exists.
assert.match(workEntitlements, /designated_free_admin_id uuid references auth\.users\(id\)/i);
assert.match(workEntitlements, /free_admin_quota bigint not null default 0/i);
assert.match(workEntitlements, /work_entitlements_one_active_free_admin/i);
assert.match(workEntitlements, /target_role is distinct from 'ADMIN'/i);
assert.match(workEntitlements, /payment_reference is not null and length\(btrim\(payment_reference\)\) > 0 and payment_verified_at is not null/i);
assert.match(workEntitlements, /revoke all on public\.owner_work_config, public\.work_entitlements from public, anon, authenticated/i);
assert.match(workEntitlements, /grant all on public\.owner_work_config, public\.work_entitlements to service_role/i);
assert.match(workEntitlements, /auth\.uid\(\) is null or p_actor_user_id is distinct from auth\.uid\(\)/i);
assert.match(workEntitlements, /user_id = auth\.uid\(\) and role = 'OWNER'/i);
assert.match(workEntitlements, /grant execute on function public\.set_designated_free_admin[\s\S]*to authenticated/i);
assert.match(workEntitlements, /grant execute on function public\.grant_verified_paid_work_entitlement[\s\S]*to service_role/i);
assert.match(workAccessGate, /auth\.getUser\(token\)/);
assert.match(workAccessGate, /\.from\("owner_work_config"\)/);
assert.match(workAccessGate, /\.from\("work_entitlements"\)/);
assert.match(workAccessGate, /config\?\.designated_free_admin_id === userId/);
assert.match(workAccessGate, /item\.plan_code === "PAID"/);
assert.match(workAccessGate, /Boolean\(item\.payment_verified_at\)/);
assert.match(workAccessGate, /role === "ADMIN"/);
assert.match(workAccessGate, /Members do not receive a Free Plan/);
assert.match(workAccessGate, /Cache-Control": "no-store"/);
assert.doesNotMatch(workAccessGate, /Access-Control-Allow-Origin["']?\s*:\s*["']\*["']/i);


const orderReview = read("../supabase/functions/admin-order-review/index.ts");
assert.match(orderReview, /Deno\.env\.get\("APP_AUTH_ALLOWED_ORIGIN"\)/);
assert.doesNotMatch(orderReview, /rakib12301111-droid\.github\.io/);
assert.match(orderReview, /admin_permission_scopes/);
assert.match(orderReview, /orders\.review/);
assert.match(orderReview, /OWNER has not granted orders\.review permission/);
assert.match(orderReview, /ADMIN permission verification unavailable/);
assert.ok(orderReview.indexOf("auth.getUser(token)") < orderReview.indexOf("admin_permission_scopes"), "order review scope lookup must follow JWT validation");


const ownerPermissionApi = read("../supabase/functions/owner-admin-permissions/index.ts");
const ownerPermissionUi = read("../app/owner/admin-permissions.js");
const ownerPermissionPage = read("../app/owner/admin-permissions.html");
const orderIntake = read("../supabase/functions/customer-order-intake/index.ts");
const workAccess = read("../supabase/functions/work-access-gate/index.ts");
const workerClaim = read("../supabase/functions/worker-claim/index.ts");
const workerAction = read("../supabase/functions/worker-job-action/index.ts");
const workerRecovery = read("../supabase/functions/worker-recover-expired/index.ts");

// OWNER permission management: verified OWNER JWT, explicit allowlist RPC, no client-side service key.
assert.match(ownerPermissionApi, /authClient\.auth\.getUser\(token\)/);
assert.match(ownerPermissionApi, /role\?\.role !== "OWNER"/);
assert.match(ownerPermissionApi, /owner_manage_admin_permission_scope/);
assert.match(ownerPermissionApi, /admin_permission_scopes/);
assert.match(ownerPermissionApi, /Access-Control-Allow-Origin/);
assert.match(ownerPermissionApi, /Cache-Control/);
assert.match(ownerPermissionUi, /gate\?\.role !== "OWNER"/);
assert.match(ownerPermissionUi, /owner-admin-permissions/);
assert.match(ownerPermissionUi, /enabled: checkbox\.checked/);
assert.match(ownerPermissionPage, /data-expected-role="OWNER"/);
assert.match(ownerPermissionPage, /ADMIN Permission Control/);

// Every deployed browser-facing function uses the configured new-app origin, never legacy Pages origin.
for (const source of [orderReview, orderIntake, workAccess, workerClaim, workerAction, workerRecovery, ownerPermissionApi]) {
  assert.match(source, /Deno\.env\.get\("APP_AUTH_ALLOWED_ORIGIN"\)/);
  assert.doesNotMatch(source, /rakib12301111-droid\.github\.io/);
  assert.match(source, /auth\.getUser\(token\)/);
}

// ADMIN-only operational actions require OWNER-granted scopes and fail closed on lookup errors.
assert.match(orderReview, /orders\.review/);
assert.match(workerRecovery, /work\.queue\.manage/);
assert.match(workAccess, /work\.read/);
for (const source of [orderReview, workerRecovery, workAccess]) {
  assert.match(source, /ADMIN permission verification unavailable/);
}
assert.match(workerClaim, /roleRow\?\.role !== "MEMBER"/);
assert.match(workerAction, /roleRow\?\.role !== "MEMBER"/);
assert.match(orderIntake, /customer_user_id: authData\.user\.id/);
assert.match(workerAction, /p_worker_id: userData\.user\.id/);
assert.match(workerClaim, /p_worker_id: userData\.user\.id/);

// Recovery requests must be limited to the exact ADMIN/MEMBER identities.
assert.ok(recovery.includes('ADMIN: "rakib12301111@gmail.com"'));
assert.ok(recovery.includes('MEMBER: "r01609066610@gmail.com"'));
assert.ok(recovery.includes("ROLE_EMAILS[role]"));
assert.ok(recovery.includes('client.auth.resend({ type: "signup"'));
assert.ok(recovery.includes("client.auth.resetPasswordForEmail"));
assert.ok(recovery.includes("administrator-side invite resend"));
assert.ok(recoveryPage.includes('name="role"'));
assert.ok(recoveryPage.includes('name="email" type="email" autocomplete="email" readonly'));
assert.match(recovery, /sessionMatchesSelectedRole\(session\)/);
assert.match(recovery, /!isAuthActionCallback \|\| !sessionMatchesSelectedRole\(data\.session\)/);
assert.match(recovery, /if \(client && isAuthActionCallback\)/);

console.log("PASS: Auth/RBAC, OWNER permission UI, all reviewed Edge Function scope/origin checks and Auto Work entitlement source safety checks. Static validation only; no live migration, payment webhook, job execution or login is performed.");
