-- Grounded in fellow (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fellowUnitCostWei : Nat := 1
def fellowMaxCap : Nat := 10000
def fellowDecimals : Nat := 9
inductive FellowErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
