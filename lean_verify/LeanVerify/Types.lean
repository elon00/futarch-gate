-- Grounded in futarch-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def futarch_gateUnitCostWei : Nat := 100000
def futarch_gateMaxCap : Nat := 10000
def futarch_gateDecimals : Nat := 18
inductive FutarchGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
