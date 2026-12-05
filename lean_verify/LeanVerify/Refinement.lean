import LeanVerify.Correctness
namespace LeanVerify
def humanity_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (humanity_gateMint humanity_gateInit 2 (2 * humanity_gateUnitCostWei)).isSome = true := by decide
example : humanity_gateMint { humanity_gateInit with locked := 2 } 1 humanity_gateUnitCostWei = none := by decide
example : humanity_gateAcceptOwner humanity_gateInit 0 = none := by decide
end LeanVerify
