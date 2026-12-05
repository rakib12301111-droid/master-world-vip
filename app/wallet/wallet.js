import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-wallet-status]");

function show(message) {
  if (status) status.textContent = message;
}

async function protectPersonalWallet() {
  if (!config.url || !config.anonKey) {
    show("Wallet access locked: Supabase connection is not configured.");
    return;
  }

  const client = createClient(config.url, config.anonKey);
  const { data, error } = await client.auth.getSession();
  const session = data?.session;

  if (error || !session) {
    window.location.replace("../member/index.html");
    return;
  }

  const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
    headers: { Authorization: `Bearer ${session.access_token}` },
  });

  if (gateError || gate?.user_id !== session.user.id ||
      !["OWNER", "ADMIN", "MEMBER"].includes(gate?.role)) {
    await client.auth.signOut();
    show("Access denied. A verified OWNER, ADMIN or MEMBER session is required.");
    return;
  }

  show("Personal Wallet access verified · " + gate.role +
    " · Provider/API and secure wallet backend are not enabled yet.");
}

protectPersonalWallet().catch(() => show("Wallet verification failed. Access remains locked."));
