import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const button = document.querySelector("[data-send-member-recovery]");
const status = document.querySelector("[data-auth-status]");

function show(message) {
  if (status) status.textContent = message;
}

async function initialize() {
  if (!config.url || !config.anonKey) {
    show("Supabase public configuration is missing. No request was sent.");
    if (button) button.disabled = true;
    return;
  }
  const client = createClient(config.url, config.anonKey);
  const { data, error } = await client.auth.getSession();
  const session = data?.session;
  if (error || !session) {
    show("No active OWNER session. Sign in through the OWNER account first. No request was sent.");
    if (button) button.disabled = true;
    return;
  }

  const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
    headers: { Authorization: `Bearer ${session.access_token}` },
  });
  if (gateError || gate?.role !== "OWNER" || gate?.user_id !== session.user.id) {
    show("OWNER permission could not be verified. Access denied; no email was requested.");
    if (button) button.disabled = true;
    return;
  }

  show("OWNER session verified. Press the button to request the MEMBER recovery email.");
  button?.addEventListener("click", async () => {
    button.disabled = true;
    show("Requesting secure recovery email…");
    try {
      const { data: result, error: invokeError } = await client.functions.invoke("member-recovery-link", {
        method: "POST",
      });
      if (invokeError || result?.success !== true || result?.deliveryAccepted !== true) {
        throw new Error("Delivery was not confirmed");
      }
      show("Email provider accepted the recovery email request for the configured MEMBER account. Check Inbox and Spam. This does not confirm that the email reached the mailbox or that a password was changed.");
    } catch {
      show("Recovery email was not confirmed. Check Edge Function deployment, OWNER role, Supabase redirect allow-list, and Resend configuration. No password or role was changed.");
    } finally {
      button.disabled = false;
    }
  });
}

initialize().catch(() => {
  show("OWNER verification failed. Access remains locked.");
  if (button) button.disabled = true;
});
