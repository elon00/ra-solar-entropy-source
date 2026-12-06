import LeanVerify.Correctness
namespace LeanVerify
def ra_solar_entropy_sourceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ra_solar_entropy_sourceMint ra_solar_entropy_sourceInit 2 (2 * ra_solar_entropy_sourceUnitCostWei)).isSome = true := by decide
example : ra_solar_entropy_sourceMint { ra_solar_entropy_sourceInit with locked := 2 } 1 ra_solar_entropy_sourceUnitCostWei = none := by decide
example : ra_solar_entropy_sourceAcceptOwner ra_solar_entropy_sourceInit 0 = none := by decide
end LeanVerify
