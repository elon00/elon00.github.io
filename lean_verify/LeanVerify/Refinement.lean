import LeanVerify.Correctness
namespace LeanVerify
def elon00_github_ioInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elon00_github_ioMint elon00_github_ioInit 2 (2 * elon00_github_ioUnitCostWei)).isSome = true := by decide
example : elon00_github_ioMint { elon00_github_ioInit with locked := 2 } 1 elon00_github_ioUnitCostWei = none := by decide
example : elon00_github_ioAcceptOwner elon00_github_ioInit 0 = none := by decide
end LeanVerify
