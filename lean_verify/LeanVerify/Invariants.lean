import LeanVerify.Transitions
namespace LeanVerify
def tribunSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tribunMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
