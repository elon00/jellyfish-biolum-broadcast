import LeanVerify.Invariants
namespace LeanVerify
theorem jellyfish_biolum_broadcast_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jellyfish_biolum_broadcastMint st amt val = none := by
  simp [jellyfish_biolum_broadcastMint, hLock]

theorem jellyfish_biolum_broadcast_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jellyfish_biolum_broadcastUnitCostWei) : jellyfish_biolum_broadcastMint st amt val = none := by
  unfold jellyfish_biolum_broadcastMint
  simp [Nat.not_le_of_lt hUnder]

theorem jellyfish_biolum_broadcast_zero_owner_rejected (st : ContractState) :
    jellyfish_biolum_broadcastAcceptOwner st 0 = none := by
  simp [jellyfish_biolum_broadcastAcceptOwner]
end LeanVerify
