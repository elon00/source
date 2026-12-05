import LeanVerify.Invariants
namespace LeanVerify
theorem source_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sourceMint st amt val = none := by
  simp [sourceMint, hLock]

theorem source_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sourceUnitCostWei) : sourceMint st amt val = none := by
  unfold sourceMint
  simp [Nat.not_le_of_lt hUnder]

theorem source_zero_owner_rejected (st : ContractState) :
    sourceAcceptOwner st 0 = none := by
  simp [sourceAcceptOwner]
end LeanVerify
