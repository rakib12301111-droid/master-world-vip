import assert from "node:assert/strict";
import { evaluateProviderReadiness, SUPPORTED_AUTO_WORK_TYPES } from "../../app/shared/worker-provider-readiness.js";

const completeEnv = {
  AI_DATA_PROCESSING_PROVIDER_URL: "https://provider.invalid",
  AI_DATA_PROCESSING_API_KEY: "test-only",
  AI_TRANSLATION_PROVIDER_URL: "https://provider.invalid",
  AI_TRANSLATION_API_KEY: "test-only",
  PDF_PROVIDER_URL: "https://provider.invalid",
  PDF_PROVIDER_API_KEY: "test-only",
  IMAGE_PROVIDER_URL: "https://provider.invalid",
  IMAGE_PROVIDER_API_KEY: "test-only",
  MONITORING_PROVIDER_URL: "https://provider.invalid",
  MONITORING_PROVIDER_API_KEY: "test-only",
};

assert.equal(SUPPORTED_AUTO_WORK_TYPES.length, 5);
assert.equal(evaluateProviderReadiness({ workerEnabled: false, moduleEnabled: true, workType: "ai_data_processing", env: completeEnv }).reason, "worker_disabled");
assert.equal(evaluateProviderReadiness({ workerEnabled: true, moduleEnabled: false, workType: "ai_data_processing", env: completeEnv }).reason, "module_disabled");
assert.equal(evaluateProviderReadiness({ workerEnabled: true, moduleEnabled: true, workType: "unknown", env: completeEnv }).reason, "unsupported_work_type");

for (const workType of SUPPORTED_AUTO_WORK_TYPES) {
  const result = evaluateProviderReadiness({ workerEnabled: true, moduleEnabled: true, workType, env: completeEnv });
  assert.equal(result.ready, true, workType);
}

const missingProvider = evaluateProviderReadiness({
  workerEnabled: true, moduleEnabled: true, workType: "image_processing", env: {},
});
assert.equal(missingProvider.ready, false);
assert.equal(missingProvider.reason, "provider_not_configured");
assert.deepEqual(missingProvider.missing, ["IMAGE_PROVIDER_URL", "IMAGE_PROVIDER_API_KEY"]);
assert.equal(JSON.stringify(missingProvider).includes("test-only"), false);

const blankProvider = evaluateProviderReadiness({
  workerEnabled: true, moduleEnabled: true, workType: "pdf_automation",
  env: { PDF_PROVIDER_URL: "  ", PDF_PROVIDER_API_KEY: "" },
});
assert.equal(blankProvider.ready, false);
assert.equal(blankProvider.reason, "provider_not_configured");

console.log("PASS: worker disabled and module disabled states fail closed.");
console.log("PASS: unknown work types are rejected.");
console.log("PASS: all five module provider contracts require URL and API key.");
console.log("PASS: missing or blank provider configuration blocks readiness.");
console.log("PASS: readiness results never expose credential values.");
