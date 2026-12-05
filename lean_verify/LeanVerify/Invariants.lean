import LeanVerify.Transitions
namespace LeanVerify
def assetmesh_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetmesh_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
