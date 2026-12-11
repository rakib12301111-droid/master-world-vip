import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const form = document.querySelector("[data-mwvip-login-form]");
const status = document.querySelector("[data-auth-status]");
const submit = form?.querySelector('button[type="submit"]');
let authReleaseEnabled = false;

function show(message) {
  if (status) status.textContent = message;
}

async function refreshAuthRelease() {
  authReleaseEnabled = false;
  if (submit) submit.disabled = true;
  if (!config.url || !config.anonKey) {
    show("Login remains disabled: secure release status is unavailable.");
    return false;
  }

  try {
    const response = await fetch(`${config.url}/functions/v1/auth-release-status`, {
      method: "GET",
      headers: { apikey: config.anonKey },
      cache: "no-store",
    });
    const result = await response.json();
    authReleaseEnabled = response.ok && result?.authReleaseEnabled === true;
  } catch {
    authReleaseEnabled = false;
  }

  if (submit) submit.disabled = !authReleaseEnabled;
  show(authReleaseEnabled
    ? "Server release control is ON. Account role verification is still required."
    : "Login remains disabled: server release control is OFF or unavailable.");
  return authReleaseEnabled;
}

if (form) {
  const role = form.dataset.expectedRole;
  const emailInput = form.elements.email;
  const enableEmail = form.querySelector("[data-enable-email]");
  // Keep the identity field read-only until the user explicitly unlocks it.
  // This prevents browser/password-manager autofill from silently choosing
  // another role account on OWNER and ADMIN login pages.
  if (emailInput && enableEmail) {
    emailInput.readOnly = true;
    enableEmail.addEventListener("click", () => {
      emailInput.readOnly = false;
      enableEmail.hidden = true;
      emailInput.focus();
    });
  }
  // The initial HTML button is disabled. It can be enabled only by the
  // authoritative server status endpoint; a missing/error response stays OFF.
  void refreshAuthRelease();

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (!(await refreshAuthRelease())) {
      show("Authentication is not released. Login remains disabled.");
      return;
    }
    if (![ "OWNER", "ADMIN", "MEMBER" ].includes(role)) {
      show("Invalid role configuration.");
      if (submit) submit.disabled = true;
      return;
    }

    if (submit) submit.disabled = true;
    show("Signing in and verifying account permissions…");
    const client = createClient(config.url, config.anonKey);
    const email = form.elements.email.value.trim();
    const password = form.elements.password.value;
    const { data, error } = await client.auth.signInWithPassword({ email, password });

    if (error || !data.session) {
      show("Login failed. Check your credentials or account status.");
      if (submit) submit.disabled = !authReleaseEnabled;
      return;
    }

    const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
      headers: { Authorization: `Bearer ${data.session.access_token}` },
    });

    if (gateError || gate?.role !== role || gate?.user_id !== data.user.id) {
      await client.auth.signOut();
      const stillReleased = await refreshAuthRelease();
      show(stillReleased
        ? "Access denied. This account does not have the required role."
        : "Login remains disabled by the server release control.");
      if (submit) submit.disabled = !stillReleased;
      return;
    }

    window.location.assign("./dashboard.html");
  });
}
