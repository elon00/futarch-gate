import LeanVerify.Correctness
namespace LeanVerify
def futarch_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (futarch_gateMint futarch_gateInit 2 (2 * futarch_gateUnitCostWei)).isSome = true := by decide
example : futarch_gateMint { futarch_gateInit with locked := 2 } 1 futarch_gateUnitCostWei = none := by decide
example : futarch_gateAcceptOwner futarch_gateInit 0 = none := by decide
end LeanVerify
