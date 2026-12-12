import { createClient } from "https://esm.sh/@supabase/supabase-js@2.120.0";

const allowedOrigin = Deno.env.get("APP_AUTH_ALLOWED_ORIGIN") ?? "";
const cors = (origin: string | null) => ({
  "Access-Control-Allow-Origin": origin === allowedOrigin ? allowedOrigin : "null",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Vary": "Origin",
});
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[1-8][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
const json = (body: unknown, status: number, headers: Record<string,string>) =>
  Response.json(body, { status, headers: { ...headers, "Cache-Control": "no-store" } });

Deno.serve(async (req: Request) => {
  const origin = req.headers.get("Origin"), headers = cors(origin);
  if (origin && (!allowedOrigin || origin !== allowedOrigin)) return json({ error: "Origin not allowed" }, 403, headers);
  if (req.method === "OPTIONS") return new Response("ok", { headers });
  if (req.method !== "POST") return json({ error: "POST required" }, 405, headers);

  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token || token === authHeader) return json({ error: "Authentication required" }, 401, headers);
  const url = Deno.env.get("SUPABASE_URL"), anon = Deno.env.get("SUPABASE_ANON_KEY"), service = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY");
  if (!url || !anon || !service) return json({ error: "Server configuration unavailable" }, 503, headers);

  const auth = createClient(url, anon, { auth: { persistSession: false } });
  const { data: authData, error: authError } = await auth.auth.getUser(token);
  if (authError || !authData.user) return json({ error: "Invalid or expired session" }, 401, headers);
  const db = createClient(url, service, { auth: { persistSession: false, autoRefreshToken: false } });
  const { data: released, error: releaseError } = await db.rpc("get_auth_release_enabled");
  if (releaseError || released !== true) return json({ error: "Authentication release is unavailable", code: releaseError ? "AUTH_RELEASE_UNAVAILABLE" : "AUTH_RELEASE_DISABLED" }, releaseError ? 503 : 423, headers);
  const userId = authData.user.id;
  const { data: roleRow, error: roleError } = await db.from("user_roles").select("role").eq("user_id", userId).maybeSingle();
  if (roleError) return json({ error: "Role verification unavailable" }, 503, headers);
  const role = roleRow?.role;
  if (!["OWNER", "ADMIN", "MEMBER"].includes(role)) return json({ error: "Mapped platform role required" }, 403, headers);

  let body: Record<string, unknown>;
  try { body = await req.json(); } catch { return json({ error: "JSON body required" }, 400, headers); }
  if (!body || typeof body !== "object" || Array.isArray(body)) return json({ error: "Object body required" }, 400, headers);
  const actionValue = body.action;
  if (typeof actionValue !== "string" || !["list", "create", "claim", "submit", "review"].includes(actionValue)) return json({ error: "Unsupported action" }, 400, headers);
  const action = actionValue;

  if (role === "ADMIN") {
    const needed = action === "claim" ? "work.execute" : "work.read";
    const { data: scope, error } = await db.from("admin_permission_scopes").select("scope_code")
      .eq("admin_user_id", userId).eq("scope_code", needed).maybeSingle();
    if (error) return json({ error: "ADMIN permission verification unavailable" }, 503, headers);
    if (!scope) return json({ error: `OWNER has not granted ${needed}` }, 403, headers);
  }

  if (action === "list") {
    let query = db.from("role_task_queue").select("id,task_code,title,description,eligible_role,required_skills,status,funding_status,reward_amount,currency,assigned_user_id,claimed_at,due_at,created_at").order("created_at", { ascending: false }).limit(100);
    if (role === "OWNER") {
      // OWNER governance view: all task states, without exposing submissions' private evidence.
    } else {
      query = query.eq("eligible_role", role).or(`status.eq.queued,assigned_user_id.eq.${userId}`);
    }
    const { data, error } = await query;
    if (error) return json({ error: "Task list unavailable" }, 503, headers);
    const { data: ownSubmissions, error: subError } = await db.from("role_task_submissions")
      .select("id,task_id,result_summary,review_status,review_note,created_at,reviewed_at")
      .eq("submitted_by", userId).order("created_at", { ascending: false }).limit(50);
    if (subError) return json({ error: "Submission list unavailable" }, 503, headers);
    return json({ success: true, role, tasks: data ?? [], my_submissions: ownSubmissions ?? [], financial_note: "No wallet, payment, or payout action is performed by this API." }, 200, headers);
  }

  if (action === "create") {
    if (role !== "OWNER") return json({ error: "Only OWNER may create and publish tasks" }, 403, headers);
    const taskCode = typeof body.task_code === "string" ? body.task_code.trim().toUpperCase() : "";
    const title = typeof body.title === "string" ? body.title.trim() : "";
    const description = typeof body.description === "string" ? body.description : "";
    const eligibleRoleValue = body.eligible_role;
    if (typeof eligibleRoleValue !== "string" || !["OWNER", "ADMIN", "MEMBER"].includes(eligibleRoleValue)) return json({ error: "Invalid eligible role" }, 400, headers);
    const eligibleRole = eligibleRoleValue;
    const skills = Array.isArray(body.required_skills) && body.required_skills.every(x => typeof x === "string" && x.length <= 40) ? body.required_skills.slice(0,20) : [];
    if (!/^[A-Z0-9_-]{3,80}$/.test(taskCode) || title.length < 3 || title.length > 160 || description.length > 10000) return json({ error: "Invalid task details" }, 400, headers);
    // Funding is deliberately not accepted from browser input. New tasks are always unfunded and zero-value.
    const { data, error } = await db.from("role_task_queue").insert({
      task_code: taskCode, title, description, eligible_role: eligibleRole, required_skills: skills,
      status: "queued", funding_status: "unfunded", reward_amount: 0, currency: "BDT", created_by: userId,
    }).select("id,task_code,title,eligible_role,status,funding_status,reward_amount,currency").single();
    if (error) return json({ error: "Task could not be created; check whether its task code already exists" }, 409, headers);
    return json({ success: true, task: data, note: "Task created as unfunded with ৳0 reward. It cannot be claimed or generate earnings until a separately verified funding workflow exists." }, 201, headers);
  }

  if (action === "claim") {
    if (role === "ADMIN") {
      const { data: scope, error } = await db.from("admin_permission_scopes").select("scope_code").eq("admin_user_id", userId).eq("scope_code", "work.execute").maybeSingle();
      if (error) return json({ error: "ADMIN execution scope verification unavailable" }, 503, headers);
      if (!scope) return json({ error: "ADMIN work.execute permission is required" }, 403, headers);
    }
    const { data, error } = await db.schema("mwvip_private").rpc("claim_role_task", { p_user_id: userId, p_role: role });
    if (error) return json({ error: "No eligible verified-funded task could be claimed" }, 409, headers);
    const task = Array.isArray(data) ? data[0] : null;
    return json({ success: true, claimed: Boolean(task), task: task ?? null, note: "Only verified-funded, positive-reward tasks are claimable." }, 200, headers);
  }

  const taskId = typeof body.task_id === "string" ? body.task_id : "";
  if (!uuid.test(taskId)) return json({ error: "Valid task_id required" }, 400, headers);

  if (action === "submit") {
    const summary = typeof body.result_summary === "string" ? body.result_summary.trim() : "";
    const evidence = body.evidence && typeof body.evidence === "object" && !Array.isArray(body.evidence) ? body.evidence : {};
    if (summary.length < 3 || summary.length > 5000 || JSON.stringify(evidence).length > 16000) return json({ error: "Invalid submission summary or evidence size" }, 400, headers);
    const { data, error } = await db.from("role_task_submissions").insert({
      task_id: taskId, submitted_by: userId, submitter_role: role, result_summary: summary, evidence,
    }).select("id,task_id,review_status,created_at").single();
    if (error) return json({ error: "Submission rejected: task must be claimed by this account and role" }, 409, headers);
    return json({ success: true, submission: data }, 201, headers);
  }

  if (role !== "OWNER") return json({ error: "Only OWNER may review task submissions" }, 403, headers);
  const decision = body.decision;
  if (decision !== "approved" && decision !== "rejected") return json({ error: "decision must be approved or rejected" }, 400, headers);
  const note = typeof body.review_note === "string" ? body.review_note.trim() : null;
  if (note && note.length > 2000) return json({ error: "Review note is too long" }, 400, headers);
  const { data: submission, error: findError } = await db.from("role_task_submissions").select("id,task_id,submitted_by,submitter_role,review_status").eq("task_id", taskId).maybeSingle();
  if (findError || !submission) return json({ error: "Submission not found" }, 404, headers);
  if (submission.review_status !== "pending") return json({ error: "Submission has already been reviewed" }, 409, headers);
  const { data, error } = await db.from("role_task_submissions").update({
    review_status: decision, reviewed_by: userId, reviewed_at: new Date().toISOString(), review_note: note,
  }).eq("id", submission.id).eq("review_status", "pending")
    .select("id,task_id,review_status,reviewed_at,review_note").maybeSingle();
  if (error || !data) return json({ error: "OWNER review could not be completed" }, 409, headers);

  if (decision === "approved") {
    const { data: task } = await db.from("role_task_queue").select("id,status,funding_status,reward_amount,currency,assigned_user_id,eligible_role").eq("id", taskId).maybeSingle();
    if (task?.status === "approved" && task.funding_status === "verified" && Number(task.reward_amount) > 0) {
      const { error: ledgerError } = await db.from("role_earnings_ledger").insert({
        task_id: task.id, user_id: task.assigned_user_id, role_snapshot: task.eligible_role,
        amount: task.reward_amount, currency: task.currency, payout_status: "eligible_unpaid",
      });
      if (ledgerError) return json({ success: true, review: data, earnings_posted: false, warning: "Review succeeded, but accrual posting requires reconciliation." }, 200, headers);
      return json({ success: true, review: data, earnings_posted: true, note: "Accrual evidence only; no wallet credit or payout." }, 200, headers);
    }
  }
  return json({ success: true, review: data, earnings_posted: false, note: "No earnings created. Task is not verified-funded with a positive reward." }, 200, headers);
});
