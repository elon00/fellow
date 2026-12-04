import LeanVerify.Transitions
namespace LeanVerify
def fellowSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fellowMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
