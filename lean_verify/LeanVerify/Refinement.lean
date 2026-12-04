import LeanVerify.Correctness
namespace LeanVerify
def cermetInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cermetMint cermetInit 2 (2 * cermetUnitCostWei)).isSome = true := by decide
example : cermetMint { cermetInit with locked := 2 } 1 cermetUnitCostWei = none := by decide
example : cermetAcceptOwner cermetInit 0 = none := by decide
end LeanVerify
