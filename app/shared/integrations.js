import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-dashboard-status]");
const signOutButton = document.querySelector("[data-sign-out]");
const roleLabel = document.querySelector("[data-role-label]");
const backDashboard = document.querySelector("[data-back-dashboard]");

function show(message) {
  if (status) status.textContent = message;
}

async function protectIntegrationCenter() {
  if (!config.url || !config.anonKey) {
    show("Access locked: secure Supabase configuration is not available.");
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
  if (gateError || gate?.user_id !== session.user.id || !["OWNER", "ADMIN", "MEMBER"].includes(gate?.role)) {
    await client.auth.signOut();
    window.location.replace("./index.html");
    return;
  }
  if (gate.role === "MEMBER") {
    window.location.replace("../member/dashboard.html");
    return;
  }

  if (roleLabel) roleLabel.textContent = gate.role;
  if (backDashboard) backDashboard.href = `../${gate.role.toLowerCase()}/dashboard.html`;
  const owner = document.querySelector("[data-owner-only]");
  const admin = document.querySelector("[data-admin-or-owner]");
  const ownerOrAdmin = document.querySelectorAll("[data-owner-or-admin]");
  if (owner) owner.hidden = gate.role !== "OWNER";
  if (admin) admin.hidden = !["OWNER", "ADMIN"].includes(gate.role);
  ownerOrAdmin.forEach((section) => { section.hidden = !["OWNER", "ADMIN"].includes(gate.role); });
  show(`Secure session verified · ${gate.role}`);
  if (signOutButton) {
    signOutButton.addEventListener("click", async () => {
      await client.auth.signOut();
      window.location.replace("./index.html");
    });
  }
}

protectIntegrationCenter().catch(() => show("Dashboard verification failed. Access remains locked."));
