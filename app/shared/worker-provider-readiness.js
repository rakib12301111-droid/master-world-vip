const MODULE_REQUIREMENTS = Object.freeze({
  ai_data_processing: ["AI_DATA_PROCESSING_PROVIDER_URL", "AI_DATA_PROCESSING_API_KEY"],
  ai_translation_documents: ["AI_TRANSLATION_PROVIDER_URL", "AI_TRANSLATION_API_KEY"],
  pdf_automation: ["PDF_PROVIDER_URL", "PDF_PROVIDER_API_KEY"],
  image_processing: ["IMAGE_PROVIDER_URL", "IMAGE_PROVIDER_API_KEY"],
  website_monitoring_reporting: ["MONITORING_PROVIDER_URL", "MONITORING_PROVIDER_API_KEY"],
});

/**
 * Fail-closed pre-claim gate for server-side workers.
 * This function is intentionally side-effect free: it never claims a job,
 * contacts a provider, or returns credential values.
 */
export function evaluateProviderReadiness({ workerEnabled, moduleEnabled, workType, env }) {
  if (workerEnabled !== true) return { ready: false, reason: "worker_disabled" };
  if (moduleEnabled !== true) return { ready: false, reason: "module_disabled" };

  const required = MODULE_REQUIREMENTS[workType];
  if (!required) return { ready: false, reason: "unsupported_work_type" };

  const missing = required.filter((name) => {
    const value = env?.[name];
    return typeof value !== "string" || value.trim().length === 0;
  });
  if (missing.length) {
    return { ready: false, reason: "provider_not_configured", missing };
  }

  return { ready: true, reason: "provider_configured", missing: [] };
}

export const SUPPORTED_AUTO_WORK_TYPES = Object.freeze(Object.keys(MODULE_REQUIREMENTS));
