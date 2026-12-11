const OWNER_SHARE_BPS = 2000;
const MONEY_FIELDS = Object.freeze([
  "settledGrossRevenuePoisha",
  "refundsPoisha",
  "chargebacksPoisha",
  "paymentFeesPoisha",
  "directDeliveryCostsPoisha",
  "operatingCostsPoisha",
  "taxLegalReservePoisha",
  "protectedMemberLiabilitiesPoisha",
  "requiredRefundReservePoisha",
]);

function validateAmount(value, field) {
  if (!Number.isSafeInteger(value) || value < 0) {
    throw new TypeError(field + " must be a non-negative safe integer in poisha");
  }
  return value;
}

/**
 * Calculate distributable profit only from a reconciled evidence set.
 * All amounts are integer poisha (100 poisha = ৳1). This function never
 * reads a wallet balance, estimates revenue, or authorizes a payout.
 */
export function calculateVerifiedProfit(input = {}) {
  if (input.evidenceStatus !== "VERIFIED_SETTLED_AND_RECONCILED") {
    return Object.freeze({
      status: "NOT_VERIFIED",
      currency: "BDT",
      unit: "poisha",
      values: Object.freeze(Object.fromEntries(MONEY_FIELDS.map((field) => [field, 0]))),
      distributableNetProfitPoisha: 0,
      ownerAllocationPoisha: 0,
      availableOwnerWithdrawalPoisha: 0,
      reason: "settlement_evidence_missing_or_unreconciled",
    });
  }

  const values = Object.fromEntries(MONEY_FIELDS.map((field) => [
    field, validateAmount(input[field] ?? 0, field),
  ]));
  const deductions = MONEY_FIELDS.slice(1).reduce((sum, field) => sum + values[field], 0);
  const rawProfit = values.settledGrossRevenuePoisha - deductions;
  const distributable = Math.max(0, rawProfit);
  const ownerAllocation = Math.floor((distributable * OWNER_SHARE_BPS) / 10000);

  return Object.freeze({
    status: "VERIFIED",
    currency: "BDT",
    unit: "poisha",
    values: Object.freeze(values),
    rawNetAfterDeductionsPoisha: rawProfit,
    deficitPoisha: Math.max(0, -rawProfit),
    distributableNetProfitPoisha: distributable,
    ownerAllocationPoisha: ownerAllocation,
    availableOwnerWithdrawalPoisha: 0,
    withdrawalStatus: "REQUIRES_SEPARATE_SETTLEMENT_AND_OWNER_APPROVAL",
  });
}

export const VERIFIED_PROFIT_MONEY_FIELDS = MONEY_FIELDS;
