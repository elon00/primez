import LeanVerify.Invariants
namespace LeanVerify
theorem primez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : primezMint st amt val = none := by
  simp [primezMint, hLock]

theorem primez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * primezUnitCostWei) : primezMint st amt val = none := by
  unfold primezMint
  simp [Nat.not_le_of_lt hUnder]

theorem primez_zero_owner_rejected (st : ContractState) :
    primezAcceptOwner st 0 = none := by
  simp [primezAcceptOwner]
end LeanVerify
