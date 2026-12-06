-- Grounded in tensorx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tensorx_gateUnitCostWei : Nat := 100000
def tensorx_gateMaxCap : Nat := 10000
def tensorx_gateDecimals : Nat := 18
inductive TensorxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
