import LeanVerify.Transitions
namespace LeanVerify
def synthetic_prion_propagateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synthetic_prion_propagateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
