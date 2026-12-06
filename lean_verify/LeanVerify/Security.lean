import LeanVerify.Invariants
namespace LeanVerify
theorem zkbridge_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkbridge_gateMint st amt val = none := by
  simp [zkbridge_gateMint, hLock]

theorem zkbridge_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkbridge_gateUnitCostWei) : zkbridge_gateMint st amt val = none := by
  unfold zkbridge_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkbridge_gate_zero_owner_rejected (st : ContractState) :
    zkbridge_gateAcceptOwner st 0 = none := by
  simp [zkbridge_gateAcceptOwner]
end LeanVerify
