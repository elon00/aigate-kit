import LeanVerify.Invariants
namespace LeanVerify
theorem aigate_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aigate_kitMint st amt val = none := by
  simp [aigate_kitMint, hLock]

theorem aigate_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aigate_kitUnitCostWei) : aigate_kitMint st amt val = none := by
  unfold aigate_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem aigate_kit_zero_owner_rejected (st : ContractState) :
    aigate_kitAcceptOwner st 0 = none := by
  simp [aigate_kitAcceptOwner]
end LeanVerify
