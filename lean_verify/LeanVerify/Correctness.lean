import LeanVerify.Security
namespace LeanVerify
theorem ra_solar_entropy_source_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ra_solar_entropy_sourceMint st amt val = some st') :
    st'.totalSupply <= ra_solar_entropy_sourceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ra_solar_entropy_sourceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ra_solar_entropy_source_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ra_solar_entropy_sourceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ra_solar_entropy_sourceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
