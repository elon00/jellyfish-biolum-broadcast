import LeanVerify.Security
namespace LeanVerify
theorem jellyfish_biolum_broadcast_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : jellyfish_biolum_broadcastMint st amt val = some st') :
    st'.totalSupply <= jellyfish_biolum_broadcastMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold jellyfish_biolum_broadcastMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem jellyfish_biolum_broadcast_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : jellyfish_biolum_broadcastMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold jellyfish_biolum_broadcastMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
