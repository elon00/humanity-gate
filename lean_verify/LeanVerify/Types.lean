-- Grounded in humanity-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def humanity_gateUnitCostWei : Nat := 100000
def humanity_gateMaxCap : Nat := 10000
def humanity_gateDecimals : Nat := 18
inductive HumanityGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
