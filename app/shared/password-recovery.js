import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-auth-status]");
const emailForm = document.querySelector("[data-email-form]");
const passwordForm = document.querySelector("[data-new-password-form]");
const redirectTo = new URL("./password-recovery.html", window.location.href).toString();

function show(message) {
  if (status) status.textContent = message;
}
const client = config.url && config.anonKey
  ? createClient(config.url, config.anonKey, { auth: { detectSessionInUrl: true, persistSession: true, autoRefreshToken: true } })
  : null;

if (!client) show("Account recovery is unavailable: Supabase public configuration is missing.");

if (client) {
  client.auth.onAuthStateChange((event, session) => {
    if (event === "PASSWORD_RECOVERY" && session) {
      if (passwordForm) passwordForm.hidden = false;
      show("Recovery link verified. Set a new password below.");
    }
  });
  client.auth.getSession().then(({ data }) => {
    if (data?.session && window.location.hash.includes("type=recovery")) {
      if (passwordForm) passwordForm.hidden = false;
      show("Recovery link verified. Set a new password below.");
    }
  });
}

emailForm?.addEventListener("submit", async (event) => {
  event.preventDefault();
  if (!client) return;
  const email = String(emailForm.elements.email?.value ?? "").trim().toLowerCase();
  const action = event.submitter?.value;
  if (!email) return show("Enter the registered email address.");
  const buttons = emailForm.querySelectorAll("button");
  buttons.forEach((button) => button.disabled = true);
  try {
    if (action === "confirm") {
      const { error } = await client.auth.resend({ type: "signup", email, options: { emailRedirectTo: redirectTo } });
      if (error) throw error;
      show("If this account is eligible for confirmation, Supabase has sent a verification email. Check Inbox and Spam.");
    } else if (action === "recovery") {
      const { error } = await client.auth.resetPasswordForEmail(email, { redirectTo });
      if (error) throw error;
      show("If this account is eligible for password recovery, Supabase has sent a reset email. Check Inbox and Spam.");
    }
  } catch {
    show("Request could not be completed. Check the registered address and Supabase Auth email/redirect settings.");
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
