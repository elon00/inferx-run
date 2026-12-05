-- Grounded in inferx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inferx_runUnitCostWei : Nat := 100000
def inferx_runMaxCap : Nat := 10000
def inferx_runDecimals : Nat := 18
inductive InferxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
