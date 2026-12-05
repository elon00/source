-- Grounded in source (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sourceUnitCostWei : Nat := 1
def sourceMaxCap : Nat := 10000
def sourceDecimals : Nat := 9
inductive SourceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
