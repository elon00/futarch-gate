import LeanVerify.Transitions
namespace LeanVerify
def futarch_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= futarch_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
