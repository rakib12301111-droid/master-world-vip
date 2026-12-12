import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import { startMemberWorkerRuntime } from "./member-worker-runtime.js";
import { renderRoleTaskQueue } from "./role-task-queue-ui.js";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const expectedRole = document.body.dataset.expectedRole;
const status = document.querySelector("[data-dashboard-status]");
const signOutButton = document.querySelector("[data-sign-out]");

function show(message) {
  if (status) status.textContent = message;
}

async function protectDashboard() {
  if (!config.url || !config.anonKey || !["OWNER", "ADMIN", "MEMBER"].includes(expectedRole)) {
    show("Dashboard is locked: Supabase connection is not configured.");
    return;
  }
  const client = createClient(config.url, config.anonKey);
  const { data: sessionData, error: sessionError } = await client.auth.getSession();
  const session = sessionData?.session;
  if (sessionError || !session) {
    window.location.replace("./index.html");
    return;
  }
  const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
    headers: { Authorization: `Bearer ${session.access_token}` },
  });
  if (gateError || gate?.role !== expectedRole || gate?.user_id !== session.user.id) {
    await client.auth.signOut();
    window.location.replace("./index.html");
    return;
  }
  const permissionScopes = gate?.permission_scopes;
  if (expectedRole === "ADMIN" && !Array.isArray(permissionScopes)) {
    await client.auth.signOut();
    window.location.replace("./index.html");
    return;
  }

  if (expectedRole === "ADMIN") {
    let visibleModules = 0;
    document.querySelectorAll("[data-required-scope]").forEach((card) => {
      const requiredScope = card.dataset.requiredScope;
      const allowed = permissionScopes.includes(requiredScope);
      card.hidden = !allowed;
      if (allowed) visibleModules += 1;
    });
    show(visibleModules > 0
      ? "ADMIN session verified · " + visibleModules + " OWNER-granted module scope(s) active"
      : "ADMIN session verified · no module scopes have been granted by OWNER yet.");
  } else {
    show("Authenticated session verified · " + expectedRole);
  }

  // MEMBER worker polling is separately feature-gated and re-checks server-side role + paid entitlement.
  if (expectedRole === "MEMBER") {
    startMemberWorkerRuntime({ client, config, userId: session.user.id, show });
  }

  await renderRoleTaskQueue({ client, role: expectedRole, permissionScopes: permissionScopes ?? [] });

  // UI visibility is not an authorization boundary; every data/action API must enforce scopes server-side.
  if (signOutButton) {
    signOutButton.addEventListener("click", async () => {
      await client.auth.signOut();
      window.location.replace("./index.html");
    });
  }
}
protectDashboard().catch(() => show("Dashboard verification failed. Access remains locked."));
