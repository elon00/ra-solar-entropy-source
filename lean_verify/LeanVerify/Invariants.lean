import LeanVerify.Transitions
namespace LeanVerify
def ra_solar_entropy_sourceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ra_solar_entropy_sourceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
