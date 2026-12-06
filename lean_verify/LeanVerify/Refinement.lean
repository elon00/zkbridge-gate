import LeanVerify.Correctness
namespace LeanVerify
def zkbridge_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zkbridge_gateMint zkbridge_gateInit 2 (2 * zkbridge_gateUnitCostWei)).isSome = true := by decide
example : zkbridge_gateMint { zkbridge_gateInit with locked := 2 } 1 zkbridge_gateUnitCostWei = none := by decide
example : zkbridge_gateAcceptOwner zkbridge_gateInit 0 = none := by decide
end LeanVerify
