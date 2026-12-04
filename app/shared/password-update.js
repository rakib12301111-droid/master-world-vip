import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const form = document.querySelector("[data-mwvip-password-update-form]");
const status = document.querySelector("[data-auth-status]");
const button = form?.querySelector('button[type="submit"]');

function show(message) {
  if (status) status.textContent = message;
}

if (!form || !button) {
  // No recovery form on this page.
} else if (!config.url || !config.anonKey) {
  button.disabled = true;
  show("Password recovery is unavailable: Supabase public configuration is missing.");
} else {
  const client = createClient(config.url, config.anonKey, {
    auth: { detectSessionInUrl: true, persistSession: true, autoRefreshToken: true },
  });
  let recoveryVerified = false;
  button.disabled = true;

  const enableFromRecovery = (event, session) => {
    if (event !== "PASSWORD_RECOVERY" || !session) return;
    recoveryVerified = true;
    button.disabled = false;
    show("Secure recovery session verified. You may now set a new password.");
  };

  client.auth.onAuthStateChange(enableFromRecovery);

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (!recoveryVerified) {
      show("A valid password-recovery email link is required. Login remains disabled.");
      return;
    }
    const password = String(form.elements.password?.value ?? "");
    const confirm = String(form.elements.confirm_password?.value ?? "");
    if (password.length < 12 || password !== confirm) {
      show("Use at least 12 characters and make both password fields match.");
      return;
    }

    button.disabled = true;
    try {
      const { data: sessionData, error: sessionError } = await client.auth.getSession();
      if (sessionError || !sessionData?.session) throw new Error("Recovery session missing");
      const { error } = await client.auth.updateUser({ password });
      if (error) throw error;
      recoveryVerified = false;
      form.reset();
      show("Password updated successfully. Login Release remains OFF until all OWNER/ADMIN/MEMBER security tests pass.");
      await client.auth.signOut();
    } catch {
      show("Password update failed or the recovery link expired. Request a new recovery email.");
      button.disabled = false;
    }
  });
}
