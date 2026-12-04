-- Grounded in strnd (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strndUnitCostWei : Nat := 1
def strndMaxCap : Nat := 10000
def strndDecimals : Nat := 9
inductive StrndErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
