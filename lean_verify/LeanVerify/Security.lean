import LeanVerify.Invariants
namespace LeanVerify
theorem ra_solar_entropy_source_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ra_solar_entropy_sourceMint st amt val = none := by
  simp [ra_solar_entropy_sourceMint, hLock]

theorem ra_solar_entropy_source_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ra_solar_entropy_sourceUnitCostWei) : ra_solar_entropy_sourceMint st amt val = none := by
  unfold ra_solar_entropy_sourceMint
  simp [Nat.not_le_of_lt hUnder]

theorem ra_solar_entropy_source_zero_owner_rejected (st : ContractState) :
    ra_solar_entropy_sourceAcceptOwner st 0 = none := by
  simp [ra_solar_entropy_sourceAcceptOwner]
end LeanVerify
