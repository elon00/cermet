import LeanVerify.Transitions
namespace LeanVerify
def cermetSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cermetMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
