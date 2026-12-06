-- Grounded in ra-solar-entropy-source (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ra_solar_entropy_sourceUnitCostWei : Nat := 100000
def ra_solar_entropy_sourceMaxCap : Nat := 10000
def ra_solar_entropy_sourceDecimals : Nat := 18
inductive RaSolarEntropySourceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
