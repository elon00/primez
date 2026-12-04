import LeanVerify.Correctness
namespace LeanVerify
def primezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (primezMint primezInit 2 (2 * primezUnitCostWei)).isSome = true := by decide
example : primezMint { primezInit with locked := 2 } 1 primezUnitCostWei = none := by decide
example : primezAcceptOwner primezInit 0 = none := by decide
end LeanVerify
