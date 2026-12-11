import assert from "node:assert/strict";
import { calculateVerifiedProfit } from "../../app/shared/verified-profit.mjs";

const unverified = calculateVerifiedProfit({
  evidenceStatus: "PENDING",
  settledGrossRevenuePoisha: 1000000,
});
assert.equal(unverified.status, "NOT_VERIFIED");
assert.equal(unverified.distributableNetProfitPoisha, 0);
assert.equal(unverified.ownerAllocationPoisha, 0);
assert.equal(unverified.availableOwnerWithdrawalPoisha, 0);

const verified = calculateVerifiedProfit({
  evidenceStatus: "VERIFIED_SETTLED_AND_RECONCILED",
  settledGrossRevenuePoisha: 2000000,
  refundsPoisha: 100000,
  chargebacksPoisha: 0,
  paymentFeesPoisha: 20000,
  directDeliveryCostsPoisha: 100000,
  operatingCostsPoisha: 50000,
  taxLegalReservePoisha: 30000,
  protectedMemberLiabilitiesPoisha: 100000,
  requiredRefundReservePoisha: 100000,
});
assert.equal(verified.status, "VERIFIED");
assert.equal(verified.distributableNetProfitPoisha, 1500000);
assert.equal(verified.ownerAllocationPoisha, 300000);
assert.equal(verified.availableOwnerWithdrawalPoisha, 0);
assert.equal(verified.withdrawalStatus, "REQUIRES_SEPARATE_SETTLEMENT_AND_OWNER_APPROVAL");

const noProfit = calculateVerifiedProfit({
  evidenceStatus: "VERIFIED_SETTLED_AND_RECONCILED",
  settledGrossRevenuePoisha: 1000,
  operatingCostsPoisha: 2000,
});
assert.equal(noProfit.distributableNetProfitPoisha, 0);
assert.equal(noProfit.ownerAllocationPoisha, 0);
assert.equal(noProfit.deficitPoisha, 1000);

assert.throws(() => calculateVerifiedProfit({
  evidenceStatus: "VERIFIED_SETTLED_AND_RECONCILED",
  settledGrossRevenuePoisha: -1,
}), /non-negative safe integer/);
assert.throws(() => calculateVerifiedProfit({
  evidenceStatus: "VERIFIED_SETTLED_AND_RECONCILED",
  settledGrossRevenuePoisha: 1.25,
}), /non-negative safe integer/);

console.log("PASS: pending/unreconciled evidence never creates revenue or profit.");
console.log("PASS: verified BDT amounts deduct refunds, fees, costs, liabilities and reserves.");
console.log("PASS: Owner allocation is 20% of distributable net profit only.");
console.log("PASS: profit cannot authorize an Owner withdrawal.");
console.log("PASS: invalid/fractional/negative poisha amounts are rejected.");
