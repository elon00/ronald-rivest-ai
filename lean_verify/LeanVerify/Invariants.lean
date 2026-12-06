import LeanVerify.Transitions
namespace LeanVerify
def ronald_rivest_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ronald_rivest_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
