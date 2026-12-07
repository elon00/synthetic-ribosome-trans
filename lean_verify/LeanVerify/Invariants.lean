import LeanVerify.Transitions
namespace LeanVerify
def synthetic_ribosome_transSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synthetic_ribosome_transMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
