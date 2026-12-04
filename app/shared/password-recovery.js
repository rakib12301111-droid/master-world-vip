import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-auth-status]");
const emailForm = document.querySelector("[data-email-form]");
const passwordForm = document.querySelector("[data-new-password-form]");
const roleInput = emailForm?.elements.role;
const emailInput = emailForm?.elements.email;
const redirectTo = new URL("./password-recovery.html", window.location.href).toString();

// Fixed role-to-address mapping: users cannot submit an arbitrary recipient.
const ROLE_EMAILS = Object.freeze({
  ADMIN: "rakib12301111@gmail.com",
  MEMBER: "r01609066610@gmail.com",
});

function show(message) {
  if (status) status.textContent = message;
}

function syncRoleAddress() {
  const role = String(roleInput?.value ?? "").toUpperCase();
  if (emailInput) emailInput.value = ROLE_EMAILS[role] ?? "";
}

const client = config.url && config.anonKey
  ? createClient(config.url, config.anonKey, { auth: { detectSessionInUrl: true, persistSession: true, autoRefreshToken: true } })
  : null;

if (!client) show("Account recovery is unavailable: new-project Supabase public configuration is missing.");

if (roleInput) {
  roleInput.addEventListener("change", syncRoleAddress);
  syncRoleAddress();
}

if (client) {
  client.auth.onAuthStateChange((event, session) => {
    if (session && (event === "PASSWORD_RECOVERY" || event === "SIGNED_IN")) {
      if (passwordForm) passwordForm.hidden = false;
      show("Recovery link verified. Set a new password below. Login remains disabled pending security tests.");
    }
  });
  client.auth.getSession().then(({ data }) => {
    if (data?.session && passwordForm) {
      passwordForm.hidden = false;
      show("A valid account session is available. Set a new password only if this session came from your recovery email.");
    }
  });
}

emailForm?.addEventListener("submit", async (event) => {
  event.preventDefault();
  if (!client) return;
  const role = String(roleInput?.value ?? "").toUpperCase();
  const email = ROLE_EMAILS[role];
  const action = event.submitter?.value;
  if (!email || emailInput?.value !== email) return show("Role and registered email mapping did not match. No request was sent.");
  if (action !== "confirm" && action !== "recovery") return;
  const buttons = emailForm.querySelectorAll("button");
  buttons.forEach((button) => button.disabled = true);
  try {
    if (action === "confirm") {
      const { error } = await client.auth.resend({ type: "signup", email, options: { emailRedirectTo: redirectTo } });
      if (error) throw error;
      show("Supabase accepted the confirmation request for the selected role if that account is eligible for signup confirmation. Check the matching Gmail Inbox and Spam. If the account was created by invitation, Supabase may require an administrator-side invite resend instead.");
    } else {
      const { error } = await client.auth.resetPasswordForEmail(email, { redirectTo });
      if (error) throw error;
      show("Supabase accepted the password-reset request if the selected account is eligible. Check the matching Gmail Inbox and Spam. This does not set a password or enable login.");
    }
  } catch {
    show("Supabase did not confirm that an email was sent. Check Auth email provider, rate limits, redirect allow-list, and whether this account was created by signup or invitation. No password or role was changed.");
  } finally {
    buttons.forEach((button) => button.disabled = false);
  }
});

passwordForm?.addEventListener("submit", async (event) => {
  event.preventDefault();
  if (!client) return;
  const password = String(passwordForm.elements.password?.value ?? "");
  if (password.length < 12) return show("Use a password with at least 12 characters.");
  const button = passwordForm.querySelector("button");
  if (button) button.disabled = true;
  try {
    const { data } = await client.auth.getSession();
    if (!data?.session) throw new Error("Recovery session missing");
    const { error } = await client.auth.updateUser({ password });
    if (error) throw error;
    show("Password updated. Login remains disabled until all role security tests pass.");
    passwordForm.reset();
  } catch {
    show("Password update failed or the recovery link expired. Request a new reset email.");
  } finally {
    if (button) button.disabled = false;
  }
});
