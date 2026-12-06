-- Grounded in synthetic-ribosome-trans (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synthetic_ribosome_transUnitCostWei : Nat := 100000
def synthetic_ribosome_transMaxCap : Nat := 10000
def synthetic_ribosome_transDecimals : Nat := 18
inductive SyntheticRibosomeTransErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
