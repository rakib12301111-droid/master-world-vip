const POLL_INTERVAL_MS = 30_000;

/**
 * Guarded MEMBER worker runtime.
 * - Disabled by default in public config.
 * - Revalidates the current session, MEMBER role, and paid entitlement server-side.
 * - Does not claim jobs unless a real job handler is registered by the application.
 * - Never bypasses work-access-gate or the worker Edge Functions' JWT checks.
 */
export function startMemberWorkerRuntime({ client, config, userId, show }) {
  if (config.workerRuntimeEnabled !== true || !client || !userId) return () => {};

  let stopped = false;
  let timer = null;
  let checking = false;

  const stop = () => {
    stopped = true;
    if (timer !== null) window.clearTimeout(timer);
    timer = null;
  };

  const invokeWithSession = async (functionName, body) => {
    const { data: current, error: sessionError } = await client.auth.getSession();
    const session = current?.session;
    if (sessionError || !session || session.user.id !== userId) {
      throw new Error("MEMBER session unavailable");
    }
    return client.functions.invoke(functionName, {
      body,
      headers: { Authorization: `Bearer ${session.access_token}` },
    });
  };

  const tick = async () => {
    if (stopped || checking) return;
    checking = true;
    try {
      const { data: current, error: sessionError } = await client.auth.getSession();
      const session = current?.session;
      if (sessionError || !session || session.user.id !== userId) {
        show("Worker paused · valid MEMBER session required.");
        stop();
        return;
      }

      const { data: role, error: roleError } = await invokeWithSession("role-gate");
      if (roleError || role?.role !== "MEMBER" || role?.user_id !== userId) {
        show("Worker blocked · MEMBER role verification failed.");
        stop();
        return;
      }

      const { data: access, error: accessError } = await invokeWithSession("work-access-gate");
      if (accessError || access?.allowed !== true || access?.role !== "MEMBER" || access?.user_id !== userId) {
        show("Worker paused · active verified Paid Plan and available quota are required.");
        return;
      }

      // Claiming a lease without an implemented job processor could strand a real job.
      // Keep preflight polling safe until the app registers a reviewed handler.
      const handler = window.MWVIP_WORKER_JOB_HANDLER;
      if (typeof handler !== "function") {
        show("Worker preflight verified · job processing is not enabled yet.");
        return;
      }

      const { data: claim, error: claimError } = await invokeWithSession("worker-claim", { lease_seconds: 300 });
      if (claimError) {
        show("Worker claim unavailable · no job was started.");
        return;
      }
      if (!claim?.claimed || !claim.job?.job_id) {
        show("Worker ready · no assigned eligible job is available.");
        return;
      }

      const actions = {
        heartbeat: (lease_seconds = 300) => invokeWithSession("worker-job-action", {
          job_id: claim.job.job_id, action: "heartbeat", lease_seconds,
        }),
        submit: (result_summary) => invokeWithSession("worker-job-action", {
          job_id: claim.job.job_id, action: "submit", result_summary,
        }),
        fail: (error_code) => invokeWithSession("worker-job-action", {
          job_id: claim.job.job_id, action: "fail", error_code,
        }),
      };
      try {
        await handler(claim.job, actions);
      } catch {
        // Best-effort release through the authenticated action endpoint; lease recovery remains the fallback.
        await actions.fail("HANDLER_ERROR").catch(() => undefined);
        show("Worker handler failed · job failure was reported when the lease was still valid.");
      }
    } catch {
      show("Worker paused · session or server verification unavailable.");
    } finally {
      checking = false;
      if (!stopped) timer = window.setTimeout(tick, POLL_INTERVAL_MS);
    }
  };

  const { data: authListener } = client.auth.onAuthStateChange((event, session) => {
    if (event === "SIGNED_OUT" || !session || session.user.id !== userId) stop();
  });

  timer = window.setTimeout(tick, 0);
  return () => {
    stop();
    authListener?.subscription?.unsubscribe();
  };
}
