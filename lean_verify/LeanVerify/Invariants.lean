import LeanVerify.Transitions
namespace LeanVerify
def zkbridge_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zkbridge_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
