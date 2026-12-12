import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const config = window.MWVIP_SUPABASE_CONFIG ?? {};
const status = document.querySelector("[data-status]");
const list = document.querySelector("[data-admin-list]");
const signOut = document.querySelector("[data-sign-out]");
const client = config.url && config.anonKey ? createClient(config.url, config.anonKey) : null;

// OWNER-approved least-privilege UI: only these five read-only scopes are selectable.
const approvedReadOnlyScopes = [
  "work.read",
  "ads.read",
  "orders.read",
  "subscriptions.read",
  "integrations.read"
];

const labels = {
  "work.read": "Automatic Work · Read",
  "ads.read": "Ads · Read",
  "orders.read": "Customer Orders · Read",
  "subscriptions.read": "Subscriptions · Read",
  "integrations.read": "App Connections · Read"
};

function message(value) { status.textContent = value; }

async function loadInventory(session) {
  message("ADMIN permission তালিকা লোড হচ্ছে…");
  const response = await fetch(config.url + "/functions/v1/owner-admin-permissions", {
    headers: { Authorization: "Bearer " + session.access_token, apikey: config.anonKey }
  });
  const result = await response.json().catch(() => ({}));
  if (!response.ok) throw new Error(result.error || "Permission inventory could not be loaded");
  list.replaceChildren();
  if (!result.admins?.length) {
    const empty = document.createElement("p");
    empty.textContent = "কোনো ADMIN role mapping পাওয়া যায়নি।";
    list.append(empty);
  }
  for (const admin of result.admins) {
    const card = document.createElement("article");
    card.className = "admin-card";
    const title = document.createElement("h2");
    title.textContent = admin.email || ("ADMIN · " + admin.user_id);
    const id = document.createElement("p");
    id.className = "hint";
    id.textContent = "User ID: " + admin.user_id;
    const scopeList = document.createElement("div");
    scopeList.className = "scope-list";
    const available = new Set(result.available_scopes || []);
    for (const scope of approvedReadOnlyScopes) {
      if (!available.has(scope)) continue;
      const row = document.createElement("label");
      row.className = "scope-item";
      const checkbox = document.createElement("input");
      checkbox.type = "checkbox";
      checkbox.checked = (admin.scopes || []).includes(scope);
      checkbox.setAttribute("aria-label", labels[scope]);
      checkbox.addEventListener("change", async () => {
        checkbox.disabled = true;
        message((checkbox.checked ? "Permission grant" : "Permission revoke") + " যাচাই হচ্ছে…");
        try {
          const update = await fetch(config.url + "/functions/v1/owner-admin-permissions", {
            method: "POST",
            headers: {
              Authorization: "Bearer " + session.access_token,
              apikey: config.anonKey,
              "Content-Type": "application/json"
            },
            body: JSON.stringify({ admin_user_id: admin.user_id, scope_code: scope, enabled: checkbox.checked })
          });
          const outcome = await update.json().catch(() => ({}));
          if (!update.ok || !outcome.success) throw new Error(outcome.error || "Permission update failed");
          message("সফল: " + labels[scope] + (checkbox.checked ? " অনুমোদিত হয়েছে।" : " প্রত্যাহার হয়েছে।"));
          await loadInventory(session);
        } catch (error) {
          checkbox.checked = !checkbox.checked;
          checkbox.disabled = false;
          message(error.message || "Permission update ব্যর্থ; কোনো অনুমতি পরিবর্তন নিশ্চিত হয়নি।");
        }
      });
      const text = document.createElement("span");
      text.textContent = labels[scope];
      row.append(checkbox, text);
      scopeList.append(row);
    }
    if (!scopeList.children.length) {
      const unavailable = document.createElement("p");
      unavailable.className = "hint";
      unavailable.textContent = "অনুমোদিত Read-only scope তালিকা API থেকে পাওয়া যায়নি; নিরাপত্তার জন্য কোনো পরিবর্তন দেখানো হচ্ছে না।";
      card.append(title, id, unavailable);
    } else {
      card.append(title, id, scopeList);
    }
    list.append(card);
  }
  message("OWNER session যাচাই হয়েছে · " + (result.admins?.length || 0) + " ADMIN account পাওয়া গেছে।");
}

async function start() {
  if (!client) throw new Error("Supabase configuration missing; access remains locked.");
  const { data, error } = await client.auth.getSession();
  const session = data?.session;
  if (error || !session) {
    window.location.replace("./index.html");
    return;
  }
  const { data: gate, error: gateError } = await client.functions.invoke("role-gate", {
    headers: { Authorization: "Bearer " + session.access_token }
  });
  if (gateError || gate?.role !== "OWNER" || gate?.user_id !== session.user.id) {
    await client.auth.signOut();
    window.location.replace("./index.html");
    return;
  }
  await loadInventory(session);
}
signOut?.addEventListener("click", async () => {
  await client?.auth.signOut();
  window.location.replace("./index.html");
});
start().catch((error) => message(error.message || "Verification failed; access remains locked."));
