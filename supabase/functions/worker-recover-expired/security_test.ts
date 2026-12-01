import {
  constantTimeEqual,
  isValidSchedulerSecret,
  parseRecoveryBatchSize,
} from "./security.ts";

function assert(condition: unknown, message: string): asserts condition {
  if (!condition) throw new Error(message);
}

Deno.test("scheduler secret accepts only matching credentials of at least 32 chars", () => {
  const valid = "mwvip-test-scheduler-secret-0123456789";
  assert(isValidSchedulerSecret(valid, valid), "matching long secret should pass");
  assert(!isValidSchedulerSecret(valid, "mwvip-test-scheduler-secret-012345678X"), "mismatched secret should fail");
  assert(!isValidSchedulerSecret("short-secret", "short-secret"), "short secret should fail");
  assert(!isValidSchedulerSecret(valid, ""), "missing supplied secret should fail");
  assert(!isValidSchedulerSecret("", valid), "missing configured secret should fail");
});

Deno.test("constant-time comparison handles unequal lengths and unicode safely", () => {
  assert(constantTimeEqual("same-value", "same-value"), "identical strings should match");
  assert(!constantTimeEqual("same-value", "same-value-extra"), "different lengths should not match");
  assert(constantTimeEqual("বাংলা-secret-01234567890123456789", "বাংলা-secret-01234567890123456789"), "identical unicode strings should match");
  assert(!constantTimeEqual("বাংলা-secret-01234567890123456789", "বাংলা-secret-01234567890123456780"), "different unicode strings should not match");
});

Deno.test("recovery batch size defaults to 100 and accepts only integer numbers from 1 to 500", () => {
  assert(parseRecoveryBatchSize(undefined) === 100, "missing value should default to 100");
  assert(parseRecoveryBatchSize(1) === 1, "minimum batch size should pass");
  assert(parseRecoveryBatchSize(500) === 500, "maximum batch size should pass");
  for (const invalid of [0, -1, 501, 1.5, NaN, Infinity, "100", true, null, {}]) {
    assert(parseRecoveryBatchSize(invalid) === null, `invalid batch size should fail: ${String(invalid)}`);
  }
});
