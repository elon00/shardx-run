import LeanVerify.Transitions
namespace LeanVerify
def shardx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shardx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
