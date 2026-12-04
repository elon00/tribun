-- Grounded in tribun (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tribunUnitCostWei : Nat := 1
def tribunMaxCap : Nat := 10000
def tribunDecimals : Nat := 9
inductive TribunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
