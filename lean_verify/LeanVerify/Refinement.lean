import LeanVerify.Correctness
namespace LeanVerify
def nexusseq_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusseq_kitMint nexusseq_kitInit 2 (2 * nexusseq_kitUnitCostWei)).isSome = true := by decide
example : nexusseq_kitMint { nexusseq_kitInit with locked := 2 } 1 nexusseq_kitUnitCostWei = none := by decide
example : nexusseq_kitAcceptOwner nexusseq_kitInit 0 = none := by decide
end LeanVerify
