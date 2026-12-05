import LeanVerify.Invariants
namespace LeanVerify
theorem futarch_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : futarch_gateMint st amt val = none := by
  simp [futarch_gateMint, hLock]

theorem futarch_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * futarch_gateUnitCostWei) : futarch_gateMint st amt val = none := by
  unfold futarch_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem futarch_gate_zero_owner_rejected (st : ContractState) :
    futarch_gateAcceptOwner st 0 = none := by
  simp [futarch_gateAcceptOwner]
end LeanVerify
