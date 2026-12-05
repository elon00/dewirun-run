-- Grounded in dewirun-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dewirun_runUnitCostWei : Nat := 100000
def dewirun_runMaxCap : Nat := 10000
def dewirun_runDecimals : Nat := 18
inductive DewirunRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
