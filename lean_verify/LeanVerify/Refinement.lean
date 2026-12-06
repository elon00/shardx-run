import LeanVerify.Correctness
namespace LeanVerify
def shardx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shardx_runMint shardx_runInit 2 (2 * shardx_runUnitCostWei)).isSome = true := by decide
example : shardx_runMint { shardx_runInit with locked := 2 } 1 shardx_runUnitCostWei = none := by decide
example : shardx_runAcceptOwner shardx_runInit 0 = none := by decide
end LeanVerify
