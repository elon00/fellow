import LeanVerify.Correctness
namespace LeanVerify
def fellowInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fellowMint fellowInit 2 (2 * fellowUnitCostWei)).isSome = true := by decide
example : fellowMint { fellowInit with locked := 2 } 1 fellowUnitCostWei = none := by decide
example : fellowAcceptOwner fellowInit 0 = none := by decide
end LeanVerify
