// Public browser configuration only. Publishable keys are intended for browser use.
// Never place Supabase secret/service-role keys, DB passwords, or access tokens here.
window.MWVIP_SUPABASE_CONFIG = Object.freeze({
  url: "https://arjgfuerunsxkonfkord.supabase.co",
  anonKey: "sb_publishable_Zk8M-HIqGfGRLW8yfoC_PA_t7vVDLKe",
  authReleaseEnabled: false,
  // Explicit kill switch: keep false until live MEMBER auth and test-job acceptance pass.
  workerRuntimeEnabled: false
});
