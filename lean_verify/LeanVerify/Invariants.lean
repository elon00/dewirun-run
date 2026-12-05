import LeanVerify.Transitions
namespace LeanVerify
def dewirun_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dewirun_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
