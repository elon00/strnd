import LeanVerify.Invariants
namespace LeanVerify
theorem strnd_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strndMint st amt val = none := by
  simp [strndMint, hLock]

theorem strnd_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strndUnitCostWei) : strndMint st amt val = none := by
  unfold strndMint
  simp [Nat.not_le_of_lt hUnder]

theorem strnd_zero_owner_rejected (st : ContractState) :
    strndAcceptOwner st 0 = none := by
  simp [strndAcceptOwner]
end LeanVerify
