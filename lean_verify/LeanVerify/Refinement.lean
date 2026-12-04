import LeanVerify.Correctness
namespace LeanVerify
def voltaxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (voltaxMint voltaxInit 2 (2 * voltaxUnitCostWei)).isSome = true := by decide
example : voltaxMint { voltaxInit with locked := 2 } 1 voltaxUnitCostWei = none := by decide
example : voltaxAcceptOwner voltaxInit 0 = none := by decide
end LeanVerify
