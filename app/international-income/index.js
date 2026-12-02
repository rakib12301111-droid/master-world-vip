import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-income-status]");
const signOutButton = document.querySelector("[data-sign-out]");
const backDashboard = document.querySelector("[data-back-dashboard]");

function show(message) {
  if (status) status.textContent = message;
}

async function protectIncomeModule() {
  if (!config.url || !config.anonKey) {
    show("Access locked: secure Supabase configuration is not available.");
    return;
  }
  const client = createClient(config.url, config.anonKey);
  const { data: sessionData, error: sessionError } = await client.auth.getSession();
  const session = sessionData?.session;
  if (sessionError || !session) {
    window.location.replace("../index.html");
    return;
  }
  const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
    headers: { Authorization: `Bearer ${session.access_token}` },
  });
  if (gateError || gate?.user_id !== session.user.id || !["OWNER", "ADMIN", "MEMBER"].includes(gate?.role)) {
    await client.auth.signOut();
    window.location.replace("../index.html");
    return;
  }
  const owner = document.querySelector("[data-owner-only]");
  const admin = document.querySelector("[data-admin-or-owner]");
  if (owner) owner.hidden = gate.role !== "OWNER";
  if (admin) admin.hidden = !["OWNER", "ADMIN"].includes(gate.role);
  if (backDashboard) backDashboard.href = `../${gate.role.toLowerCase()}/dashboard.html`;
  show(`Secure session verified · ${gate.role} · income service not yet activated`);
  if (signOutButton) {
    signOutButton.addEventListener("click", async () => {
      await client.auth.signOut();
      window.location.replace("../index.html");
    });
  }
}
protectIncomeModule().catch(() => show("Dashboard verification failed. Access remains locked."));
