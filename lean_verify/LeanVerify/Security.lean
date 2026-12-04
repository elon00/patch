import LeanVerify.Invariants
namespace LeanVerify
theorem patch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : patchMint st amt val = none := by
  simp [patchMint, hLock]

theorem patch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * patchUnitCostWei) : patchMint st amt val = none := by
  unfold patchMint
  simp [Nat.not_le_of_lt hUnder]

theorem patch_zero_owner_rejected (st : ContractState) :
    patchAcceptOwner st 0 = none := by
  simp [patchAcceptOwner]
end LeanVerify
