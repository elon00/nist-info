import LeanVerify.Correctness
namespace LeanVerify
def nist_infoInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nist_infoMint nist_infoInit 2 (2 * nist_infoUnitCostWei)).isSome = true := by decide
example : nist_infoMint { nist_infoInit with locked := 2 } 1 nist_infoUnitCostWei = none := by decide
example : nist_infoAcceptOwner nist_infoInit 0 = none := by decide
end LeanVerify
