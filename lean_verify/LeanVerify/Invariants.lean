import LeanVerify.Transitions
namespace LeanVerify
def songSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= songMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
