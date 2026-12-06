-- Grounded in ronald-rivest-ai (contracts/LaunchpadToken.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def ronald_rivest_aiUnitCostWei : Nat := 1
def ronald_rivest_aiMaxCap : Nat := 10000
def ronald_rivest_aiDecimals : Nat := 9
inductive RonaldRivestAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
