import { createClient } from "https://esm.sh/@supabase/supabase-js@2";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-auth-status]");
const emailForm = document.querySelector("[data-email-form]");
const passwordForm = document.querySelector("[data-new-password-form]");
const roleInput = emailForm?.elements.role;
const emailInput = emailForm?.elements.email;
const redirectTo = new URL("./password-recovery.html", window.location.href).toString();
const authHash = window.location.hash;
const isAuthActionCallback =
  new URLSearchParams(window.location.search).has("code") ||
  /(?:^|[&#])(access_token|token_hash|type)=[^&]*/i.test(authHash);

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

function sessionMatchesSelectedRole(session) {
  const role = String(roleInput?.value ?? "").toUpperCase();
  const expectedEmail = ROLE_EMAILS[role];
  const sessionEmail = String(session?.user?.email ?? "").trim().toLowerCase();
  return Boolean(expectedEmail && sessionEmail && sessionEmail === expectedEmail);
}

function showPasswordSetupForAction(session) {
  if (!passwordForm) return false;
  if (!sessionMatchesSelectedRole(session)) {
    passwordForm.hidden = true;
    show("এই নিরাপদ লিংকটি নির্বাচিত রোলের Gmail-এর সঙ্গে মেলেনি। সঠিক রোল নির্বাচন করুন; অন্য অ্যাকাউন্টের পাসওয়ার্ড পরিবর্তন করা যাবে না।");
    return false;
  }
  passwordForm.hidden = false;
  show("নিরাপদ অ্যাকাউন্ট লিংক যাচাই হয়েছে। এখন এই নির্বাচিত অ্যাকাউন্টের নতুন পাসওয়ার্ড সেট করুন। Login Release এখনো OFF।");
  return true;
}

const client = config.url && config.anonKey
  ? createClient(config.url, config.anonKey, { auth: { detectSessionInUrl: true, persistSession: true, autoRefreshToken: true } })
  : null;

if (!client) show("Account recovery is unavailable: new-project Supabase public configuration is missing.");

if (roleInput) {
  roleInput.addEventListener("change", () => {
    syncRoleAddress();
    passwordForm && (passwordForm.hidden = true);
    show("সঠিক রোল নির্বাচন করুন এবং সেই অ্যাকাউন্টের নিজস্ব নিরাপদ ইমেইল লিংক খুলুন।");
    if (client && isAuthActionCallback) {
      client.auth.getSession().then(({ data }) => {
        if (data?.session) showPasswordSetupForAction(data.session);
      });
    }
  });
  syncRoleAddress();
}

if (client) {
  client.auth.onAuthStateChange((event, session) => {
    if (event === "PASSWORD_RECOVERY" && session) {
      showPasswordSetupForAction(session);
      return;
    }
    if (event === "SIGNED_IN" && session && isAuthActionCallback) {
      showPasswordSetupForAction(session);
    }
  });

  client.auth.getSession().then(({ data }) => {
    const session = data?.session;
    if (session && isAuthActionCallback) {
      showPasswordSetupForAction(session);
    } else if (passwordForm) {
      passwordForm.hidden = true;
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
      show("Supabase accepted the signup-confirmation request if this account has a pending signup confirmation. If this MEMBER account was created by invitation, this resend method may not apply; use the administrator-side invite resend flow instead. Check the matching Gmail Inbox and Spam.");
    } else {
      const { error } = await client.auth.resetPasswordForEmail(email, { redirectTo });
      if (error) throw error;
      show("Supabase accepted the password-reset request if the selected account is eligible. Check the matching Gmail Inbox and Spam. This does not set a password or enable login.");
    }
  } catch {
    show("Supabase did not confirm that an email was sent. Check Auth email provider, SMTP, rate limits, redirect allow-list, and whether this account was created by signup or invitation. No password or role was changed.");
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
    if (!data?.session || !isAuthActionCallback || !sessionMatchesSelectedRole(data.session)) {
      throw new Error("Matching account action session missing");
    }
    const { error } = await client.auth.updateUser({ password });
    if (error) throw error;
    show("এই অ্যাকাউন্টের পাসওয়ার্ড আপডেট হয়েছে। নিরাপত্তার জন্য সেশন বন্ধ করা হচ্ছে; Login Release এখনো OFF।");
    passwordForm.reset();
    passwordForm.hidden = true;
    await client.auth.signOut();
  } catch {
    show("Password update failed, the secure action link expired, or the selected role does not match the signed-in account. Request a new email link.");
  } finally {
    if (button) button.disabled = false;
  }
});
