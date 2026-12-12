const endpoint = "role-task-queue";

export async function renderRoleTaskQueue({ client, role, permissionScopes = [] }) {
  const root = document.createElement("section");
  root.className = "dashboard-card";
  root.setAttribute("aria-labelledby", "role-task-queue-title");
  root.innerHTML = `
    <h2 id="role-task-queue-title">My Role Task Queue</h2>
    <p data-queue-note>Task data is loading…</p>
    <div data-queue-create hidden></div>
    <div data-queue-items></div>`;
  const status = document.querySelector("[data-dashboard-status]");
  status?.insertAdjacentElement("afterend", root);
  const note = root.querySelector("[data-queue-note]");
  const items = root.querySelector("[data-queue-items]");
  const createBox = root.querySelector("[data-queue-create]");
  const canRead = role !== "ADMIN" || permissionScopes.includes("work.read");
  const canClaim = role !== "ADMIN" || permissionScopes.includes("work.execute");

  async function call(payload) {
    const { data, error } = await client.functions.invoke(endpoint, { body: payload });
    if (error) throw new Error(data?.error || error.message || "Task request failed");
    if (data?.error) throw new Error(data.error);
    return data;
  }
  function button(label, handler, disabled = false) {
    const b = document.createElement("button");
    b.type = "button"; b.textContent = label; b.disabled = disabled;
    b.addEventListener("click", async () => {
      b.disabled = true;
      try { await handler(); await refresh(); }
      catch (e) { note.textContent = e instanceof Error ? e.message : "Action failed"; b.disabled = false; }
    });
    return b;
  }
  async function refresh() {
    if (!canRead) { note.textContent = "OWNER has not granted work.read. Task data is hidden."; return; }
    const data = await call({ action: "list" });
    items.replaceChildren();
    if (!data.tasks?.length) {
      const p = document.createElement("p"); p.textContent = "No tasks are currently available for this role."; items.append(p);
    }
    for (const task of data.tasks ?? []) {
      const card = document.createElement("article");
      card.className = "dashboard-card";
      const heading = document.createElement("h3"); heading.textContent = task.title;
      const detail = document.createElement("p");
      detail.textContent = `${task.task_code} · ${task.eligible_role} · ${task.status} · ${task.funding_status} · ${task.currency} ${task.reward_amount}`;
      card.append(heading, detail);
      if (task.status === "queued" && task.eligible_role === role && canClaim) {
        card.append(button("Claim task", async () => {
          const result = await call({ action: "claim" });
          note.textContent = result.claimed ? "Task claimed successfully." : "No verified-funded task is currently claimable.";
        }));
      }
      if (task.status === "claimed" && task.assigned_user_id) {
        const mine = task.assigned_user_id;
        // Server checks actual session identity; this UI only offers a submission prompt to the assigned account.
        const { data: session } = await client.auth.getUser();
        if (session?.user?.id === mine) {
          card.append(button("Submit completed work", async () => {
            const summary = window.prompt("Describe the completed work (3–5000 characters):");
            if (!summary) return;
            await call({ action: "submit", task_id: task.id, result_summary: summary, evidence: {} });
            note.textContent = "Submission sent for OWNER review.";
          }));
        }
      }
      if (role === "OWNER" && task.status === "submitted") {
        card.append(button("Approve", async () => {
          await call({ action: "review", task_id: task.id, decision: "approved", review_note: "OWNER approved after review" });
          note.textContent = "Submission approved. Earnings are not created unless verified funding exists.";
        }));
        card.append(button("Reject", async () => {
          await call({ action: "review", task_id: task.id, decision: "rejected", review_note: "OWNER rejected after review" });
          note.textContent = "Submission rejected.";
        }));
      }
      items.append(card);
    }
    for (const sub of data.my_submissions ?? []) {
      const p = document.createElement("p");
      p.textContent = `My submission · ${sub.review_status} · ${sub.result_summary}`;
      items.append(p);
    }
    note.textContent = role === "OWNER"
      ? "OWNER can create tasks and review submissions. New tasks remain unfunded with ৳0 reward."
      : role === "ADMIN"
        ? canClaim ? "ADMIN access follows OWNER-granted read and execute scopes." : "Read-only task visibility. Claim requires a separate OWNER-granted work.execute scope."
        : "MEMBER sees only their role queue and own submissions. No guaranteed task or income.";
  }

  if (role === "OWNER") {
    createBox.hidden = false;
    const form = document.createElement("form");
    form.innerHTML = `
      <label>Task code <input name="task_code" required minlength="3" maxlength="80" pattern="[A-Za-z0-9_-]+" /></label>
      <label>Task title <input name="title" required minlength="3" maxlength="160" /></label>
      <label>Description <textarea name="description" maxlength="10000"></textarea></label>
      <label>Eligible role <select name="eligible_role"><option>MEMBER</option><option>ADMIN</option><option>OWNER</option></select></label>
      <button type="submit">Create unfunded task</button>`;
    form.addEventListener("submit", async (event) => {
      event.preventDefault();
      const values = Object.fromEntries(new FormData(form).entries());
      try {
        const result = await call({ action: "create", ...values });
        note.textContent = result.note;
        form.reset();
        await refresh();
      } catch (e) { note.textContent = e instanceof Error ? e.message : "Task creation failed"; }
    });
    createBox.append(form);
  }
  try { await refresh(); } catch (e) { note.textContent = e instanceof Error ? e.message : "Task queue unavailable"; }
}
