import LeanVerify.Transitions
namespace LeanVerify
def sourceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sourceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
