import LeanVerify.Correctness
namespace LeanVerify
def tribunInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (tribunMint tribunInit 2 (2 * tribunUnitCostWei)).isSome = true := by decide
example : tribunMint { tribunInit with locked := 2 } 1 tribunUnitCostWei = none := by decide
example : tribunAcceptOwner tribunInit 0 = none := by decide
end LeanVerify
