import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const form = document.querySelector("[data-mwvip-password-update-form]");
const status = document.querySelector("[data-auth-status]");
const button = form?.querySelector('button[type="submit"]');

if (form && button) {
  const enabled = config.authReleaseEnabled === true && !!config.url && !!config.anonKey;
  button.disabled = !enabled;
  if (!enabled && status) status.textContent = "Password update remains disabled until Supabase Auth is configured and tested.";

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (!enabled) return;
    const password = form.elements.password.value;
    const confirm = form.elements.confirm_password.value;
    if (password.length < 12 || password !== confirm) {
      if (status) status.textContent = "Use at least 12 characters and make both password fields match.";
      return;
    }
    button.disabled = true;
    const client = createClient(config.url, config.anonKey);
    const { error } = await client.auth.updateUser({ password });
    if (status) status.textContent = error
      ? "Password update failed or the recovery link is invalid or expired."
      : "Password updated. You can now return to your role login page.";
    button.disabled = false;
  });
}
