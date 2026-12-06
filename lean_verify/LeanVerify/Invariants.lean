import LeanVerify.Transitions
namespace LeanVerify
def tensorx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tensorx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
