export function constantTimeEqual(a: string, b: string): boolean {
  const left = new TextEncoder().encode(a);
  const right = new TextEncoder().encode(b);
  let difference = left.length ^ right.length;
  const length = Math.max(left.length, right.length);
  for (let i = 0; i < length; i++) {
    difference |= (left[i] ?? 0) ^ (right[i] ?? 0);
  }
  return difference === 0;
}

export function isValidSchedulerSecret(configured: string, supplied: string): boolean {
  return configured.length >= 32
    && supplied.length >= 32
    && constantTimeEqual(configured, supplied);
}

export function parseRecoveryBatchSize(value: unknown): number | null {
  if (value === undefined) return 100;
  if (typeof value !== "number" || !Number.isSafeInteger(value)) return null;
  if (value < 1 || value > 500) return null;
  return value;
}
