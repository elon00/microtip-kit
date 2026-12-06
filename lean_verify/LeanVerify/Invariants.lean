import LeanVerify.Transitions
namespace LeanVerify
def microtip_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= microtip_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
