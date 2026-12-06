-- Grounded in shardx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shardx_runUnitCostWei : Nat := 100000
def shardx_runMaxCap : Nat := 10000
def shardx_runDecimals : Nat := 18
inductive ShardxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
