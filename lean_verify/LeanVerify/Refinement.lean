import LeanVerify.Correctness
namespace LeanVerify
def inferx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inferx_runMint inferx_runInit 2 (2 * inferx_runUnitCostWei)).isSome = true := by decide
example : inferx_runMint { inferx_runInit with locked := 2 } 1 inferx_runUnitCostWei = none := by decide
example : inferx_runAcceptOwner inferx_runInit 0 = none := by decide
end LeanVerify
