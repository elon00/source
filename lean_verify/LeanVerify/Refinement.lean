import LeanVerify.Correctness
namespace LeanVerify
def sourceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sourceMint sourceInit 2 (2 * sourceUnitCostWei)).isSome = true := by decide
example : sourceMint { sourceInit with locked := 2 } 1 sourceUnitCostWei = none := by decide
example : sourceAcceptOwner sourceInit 0 = none := by decide
end LeanVerify
