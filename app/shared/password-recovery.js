import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const form = document.querySelector("[data-mwvip-recovery-form]");
const status = document.querySelector("[data-auth-status]");
const button = form?.querySelector('button[type="submit"]');

if (form && button) {
  const enabled = config.authReleaseEnabled === true && !!config.url && !!config.anonKey;
  button.disabled = !enabled;
  if (!enabled && status) status.textContent = "Password recovery remains disabled until Supabase Auth is configured and tested.";

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (!enabled) return;
    button.disabled = true;
    const client = createClient(config.url, config.anonKey);
    const email = form.elements.email.value.trim();
    const redirectTo = new URL("../auth/password-update.html", window.location.href).toString();
    const { error } = await client.auth.resetPasswordForEmail(email, { redirectTo });
    if (status) status.textContent = error
      ? "Unable to request a reset. Please try again later."
      : "If this email is registered, a password reset message will be sent.";
    button.disabled = false;
  });
}
