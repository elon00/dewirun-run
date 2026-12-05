import LeanVerify.Correctness
namespace LeanVerify
def dewirun_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dewirun_runMint dewirun_runInit 2 (2 * dewirun_runUnitCostWei)).isSome = true := by decide
example : dewirun_runMint { dewirun_runInit with locked := 2 } 1 dewirun_runUnitCostWei = none := by decide
example : dewirun_runAcceptOwner dewirun_runInit 0 = none := by decide
end LeanVerify
