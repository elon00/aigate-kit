-- Grounded in aigate-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aigate_kitUnitCostWei : Nat := 100000
def aigate_kitMaxCap : Nat := 10000
def aigate_kitDecimals : Nat := 18
inductive AigateKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
