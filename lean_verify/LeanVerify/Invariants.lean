import LeanVerify.Transitions
namespace LeanVerify
def aigate_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aigate_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
