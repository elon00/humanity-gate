import LeanVerify.Transitions
namespace LeanVerify
def humanity_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= humanity_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
