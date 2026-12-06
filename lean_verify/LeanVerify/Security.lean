import LeanVerify.Invariants
namespace LeanVerify
theorem shardx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shardx_runMint st amt val = none := by
  simp [shardx_runMint, hLock]

theorem shardx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shardx_runUnitCostWei) : shardx_runMint st amt val = none := by
  unfold shardx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem shardx_run_zero_owner_rejected (st : ContractState) :
    shardx_runAcceptOwner st 0 = none := by
  simp [shardx_runAcceptOwner]
end LeanVerify
