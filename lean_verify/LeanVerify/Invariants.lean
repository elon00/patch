import LeanVerify.Transitions
namespace LeanVerify
def patchSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= patchMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
