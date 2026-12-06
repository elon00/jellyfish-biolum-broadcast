import LeanVerify.State
namespace LeanVerify
def jellyfish_biolum_broadcastMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * jellyfish_biolum_broadcastUnitCostWei then none
  else if st.totalSupply + amount > jellyfish_biolum_broadcastMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def jellyfish_biolum_broadcastAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
