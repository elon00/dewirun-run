import LeanVerify.Invariants
namespace LeanVerify
theorem dewirun_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dewirun_runMint st amt val = none := by
  simp [dewirun_runMint, hLock]

theorem dewirun_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dewirun_runUnitCostWei) : dewirun_runMint st amt val = none := by
  unfold dewirun_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem dewirun_run_zero_owner_rejected (st : ContractState) :
    dewirun_runAcceptOwner st 0 = none := by
  simp [dewirun_runAcceptOwner]
end LeanVerify
