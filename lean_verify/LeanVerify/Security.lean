import LeanVerify.Invariants
namespace LeanVerify
theorem tribun_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : tribunMint st amt val = none := by
  simp [tribunMint, hLock]

theorem tribun_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * tribunUnitCostWei) : tribunMint st amt val = none := by
  unfold tribunMint
  simp [Nat.not_le_of_lt hUnder]

theorem tribun_zero_owner_rejected (st : ContractState) :
    tribunAcceptOwner st 0 = none := by
  simp [tribunAcceptOwner]
end LeanVerify
