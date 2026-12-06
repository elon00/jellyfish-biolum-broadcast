import LeanVerify.Correctness
namespace LeanVerify
def jellyfish_biolum_broadcastInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jellyfish_biolum_broadcastMint jellyfish_biolum_broadcastInit 2 (2 * jellyfish_biolum_broadcastUnitCostWei)).isSome = true := by decide
example : jellyfish_biolum_broadcastMint { jellyfish_biolum_broadcastInit with locked := 2 } 1 jellyfish_biolum_broadcastUnitCostWei = none := by decide
example : jellyfish_biolum_broadcastAcceptOwner jellyfish_biolum_broadcastInit 0 = none := by decide
end LeanVerify
