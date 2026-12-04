import LeanVerify.Correctness
namespace LeanVerify
def patchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (patchMint patchInit 2 (2 * patchUnitCostWei)).isSome = true := by decide
example : patchMint { patchInit with locked := 2 } 1 patchUnitCostWei = none := by decide
example : patchAcceptOwner patchInit 0 = none := by decide
end LeanVerify
