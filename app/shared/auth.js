import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const form = document.querySelector("[data-mwvip-login-form]");
const status = document.querySelector("[data-auth-status]");
const submit = form?.querySelector('button[type="submit"]');

function show(message) {
  if (status) status.textContent = message;
}

if (form) {
  const role = form.dataset.expectedRole;
  if (config.authReleaseEnabled === true && config.url && config.anonKey) {
    if (submit) submit.disabled = false;
  } else {
    if (submit) submit.disabled = true;
    show("Login remains disabled until Supabase setup and all role security tests pass.");
  }

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (config.authReleaseEnabled !== true || !config.url || !config.anonKey) {
      show("Authentication is not released yet.");
      return;
    }
    if (!["OWNER", "ADMIN", "MEMBER"].includes(role)) {
      show("Invalid role configuration.");
      return;
    }

    submit.disabled = true;
    show("Signing in and verifying account permissions…");
    const client = createClient(config.url, config.anonKey);
    const email = form.elements.email.value.trim();
    const password = form.elements.password.value;
    const { data, error } = await client.auth.signInWithPassword({ email, password });

    if (error || !data.session) {
      show("Login failed. Check your credentials or account status.");
      submit.disabled = false;
      return;
    }

    const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
      headers: { Authorization: `Bearer ${data.session.access_token}` },
    });

    if (gateError || gate?.role !== role || gate?.user_id !== data.user.id) {
      await client.auth.signOut();
      show("Access denied. This account does not have the required role.");
      submit.disabled = false;
      return;
    }

    show("Role verified. Dashboard routing is not yet configured.");
    submit.disabled = false;
  });
}
