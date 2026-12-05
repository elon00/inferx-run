import LeanVerify.Transitions
namespace LeanVerify
def inferx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inferx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
