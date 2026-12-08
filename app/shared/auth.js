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
    show("নিরাপত্তা পরীক্ষা সম্পূর্ণ না হওয়া পর্যন্ত Login বন্ধ থাকবে।");
  }

  form.addEventListener("submit", async (event) => {
    event.preventDefault();
    if (config.authReleaseEnabled !== true || !config.url || !config.anonKey) {
      show("এই অ্যাপের Authentication এখনো চালু হয়নি।");
      return;
    }
    if (!["OWNER", "ADMIN", "MEMBER"].includes(role)) {
      show("অ্যাকাউন্টের Role configuration সঠিক নয়।");
      return;
    }

    const email = String(form.elements.email?.value ?? "").trim();
    const password = String(form.elements.password?.value ?? "");
    if (!email || !password) {
      show("ইমেইল ও পাসওয়ার্ড লিখুন।");
      return;
    }

    if (submit) submit.disabled = true;
    show("Login যাচাই হচ্ছে…");
    let client;
    let authenticated = false;
    try {
      client = createClient(config.url, config.anonKey);
      const { data, error } = await client.auth.signInWithPassword({ email, password });
      if (error || !data?.session || !data?.user?.id) {
        show("Login সফল হয়নি। ইমেইল, পাসওয়ার্ড ও Email Confirmation যাচাই করুন।");
        return;
      }
      authenticated = true;

      const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
        headers: { Authorization: `Bearer ${data.session.access_token}` },
      });

      if (gateError || gate?.role !== role || gate?.user_id !== data.user.id) {
        await client.auth.signOut();
        authenticated = false;
        show("প্রবেশ প্রত্যাখ্যাত। এই অ্যাকাউন্টের প্রয়োজনীয় Role নেই।");
        return;
      }

      window.location.assign("./dashboard.html");
    } catch {
      if (client && authenticated) {
        try {
          await client.auth.signOut();
        } catch {
          // Keep the user-facing error generic; never expose session or token data.
        }
      }
      show("সংযোগ বা নিরাপত্তা যাচাই ব্যর্থ হয়েছে। কিছুক্ষণ পর আবার চেষ্টা করুন।");
    } finally {
      if (submit && window.location.pathname.endsWith("/dashboard.html") === false) {
        submit.disabled = false;
      }
    }
  });
}
