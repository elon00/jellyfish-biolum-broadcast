-- Grounded in jellyfish-biolum-broadcast (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def jellyfish_biolum_broadcastUnitCostWei : Nat := 100000
def jellyfish_biolum_broadcastMaxCap : Nat := 10000
def jellyfish_biolum_broadcastDecimals : Nat := 18
inductive JellyfishBiolumBroadcastErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
