import LeanVerify.Transitions
namespace LeanVerify
def strndSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strndMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
