import LeanVerify.Correctness
namespace LeanVerify
def lexiconInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lexiconMint lexiconInit 2 (2 * lexiconUnitCostWei)).isSome = true := by decide
example : lexiconMint { lexiconInit with locked := 2 } 1 lexiconUnitCostWei = none := by decide
example : lexiconAcceptOwner lexiconInit 0 = none := by decide
end LeanVerify
