import LeanVerify.Invariants
namespace LeanVerify
theorem nexusseq_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusseq_kitMint st amt val = none := by
  simp [nexusseq_kitMint, hLock]

theorem nexusseq_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusseq_kitUnitCostWei) : nexusseq_kitMint st amt val = none := by
  unfold nexusseq_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexusseq_kit_zero_owner_rejected (st : ContractState) :
    nexusseq_kitAcceptOwner st 0 = none := by
  simp [nexusseq_kitAcceptOwner]
end LeanVerify
