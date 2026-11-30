import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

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
  show(`Authenticated session verified · ${expectedRole}`);
  if (signOutButton) {
    signOutButton.addEventListener("click", async () => {
      await client.auth.signOut();
      window.location.replace("./index.html");
    });
  }
}
protectDashboard().catch(() => show("Dashboard verification failed. Access remains locked."));
