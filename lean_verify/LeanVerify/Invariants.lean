import LeanVerify.Transitions
namespace LeanVerify
def lexiconSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lexiconMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
