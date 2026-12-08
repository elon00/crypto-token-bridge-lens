import LeanVerify.Transitions
namespace LeanVerify
def crypto_token_bridge_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crypto_token_bridge_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
