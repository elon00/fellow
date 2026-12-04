import LeanVerify.Invariants
namespace LeanVerify
theorem fellow_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fellowMint st amt val = none := by
  simp [fellowMint, hLock]

theorem fellow_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fellowUnitCostWei) : fellowMint st amt val = none := by
  unfold fellowMint
  simp [Nat.not_le_of_lt hUnder]

theorem fellow_zero_owner_rejected (st : ContractState) :
    fellowAcceptOwner st 0 = none := by
  simp [fellowAcceptOwner]
end LeanVerify
