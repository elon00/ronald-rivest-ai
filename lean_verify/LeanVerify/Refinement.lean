import LeanVerify.Correctness
namespace LeanVerify
def ronald_rivest_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ronald_rivest_aiMint ronald_rivest_aiInit 2 (2 * ronald_rivest_aiUnitCostWei)).isSome = true := by decide
example : ronald_rivest_aiMint { ronald_rivest_aiInit with locked := 2 } 1 ronald_rivest_aiUnitCostWei = none := by decide
example : ronald_rivest_aiAcceptOwner ronald_rivest_aiInit 0 = none := by decide
end LeanVerify
