-- Grounded in patch (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def patchUnitCostWei : Nat := 1
def patchMaxCap : Nat := 10000
def patchDecimals : Nat := 9
inductive PatchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
