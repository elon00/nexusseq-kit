import LeanVerify.Transitions
namespace LeanVerify
def nexusseq_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusseq_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
