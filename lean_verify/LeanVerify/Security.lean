import LeanVerify.Invariants
namespace LeanVerify
theorem ronald_rivest_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ronald_rivest_aiMint st amt val = none := by
  simp [ronald_rivest_aiMint, hLock]

theorem ronald_rivest_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ronald_rivest_aiUnitCostWei) : ronald_rivest_aiMint st amt val = none := by
  unfold ronald_rivest_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem ronald_rivest_ai_zero_owner_rejected (st : ContractState) :
    ronald_rivest_aiAcceptOwner st 0 = none := by
  simp [ronald_rivest_aiAcceptOwner]
end LeanVerify
