import LeanVerify.Correctness
namespace LeanVerify
def aigate_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aigate_kitMint aigate_kitInit 2 (2 * aigate_kitUnitCostWei)).isSome = true := by decide
example : aigate_kitMint { aigate_kitInit with locked := 2 } 1 aigate_kitUnitCostWei = none := by decide
example : aigate_kitAcceptOwner aigate_kitInit 0 = none := by decide
end LeanVerify
