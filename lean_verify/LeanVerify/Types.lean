-- Grounded in synthetic-prion-propagate (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synthetic_prion_propagateUnitCostWei : Nat := 100000
def synthetic_prion_propagateMaxCap : Nat := 10000
def synthetic_prion_propagateDecimals : Nat := 18
inductive SyntheticPrionPropagateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
