import LeanVerify.Transitions
namespace LeanVerify
def jellyfish_biolum_broadcastSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jellyfish_biolum_broadcastMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
