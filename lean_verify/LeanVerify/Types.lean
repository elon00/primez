-- Grounded in primez (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def primezUnitCostWei : Nat := 1
def primezMaxCap : Nat := 10000
def primezDecimals : Nat := 9
inductive PrimezErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
