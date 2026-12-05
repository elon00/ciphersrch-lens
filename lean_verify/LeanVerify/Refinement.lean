import LeanVerify.Correctness
namespace LeanVerify
def ciphersrch_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ciphersrch_lensMint ciphersrch_lensInit 2 (2 * ciphersrch_lensUnitCostWei)).isSome = true := by decide
example : ciphersrch_lensMint { ciphersrch_lensInit with locked := 2 } 1 ciphersrch_lensUnitCostWei = none := by decide
example : ciphersrch_lensAcceptOwner ciphersrch_lensInit 0 = none := by decide
end LeanVerify
