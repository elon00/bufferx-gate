-- Grounded in bufferx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bufferx_gateUnitCostWei : Nat := 100000
def bufferx_gateMaxCap : Nat := 10000
def bufferx_gateDecimals : Nat := 18
inductive BufferxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
