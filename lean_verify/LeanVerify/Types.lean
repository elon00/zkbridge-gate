-- Grounded in zkbridge-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkbridge_gateUnitCostWei : Nat := 100000
def zkbridge_gateMaxCap : Nat := 10000
def zkbridge_gateDecimals : Nat := 18
inductive ZkbridgeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
