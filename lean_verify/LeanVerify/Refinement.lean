import LeanVerify.Correctness
namespace LeanVerify
def assetmesh_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetmesh_lensMint assetmesh_lensInit 2 (2 * assetmesh_lensUnitCostWei)).isSome = true := by decide
example : assetmesh_lensMint { assetmesh_lensInit with locked := 2 } 1 assetmesh_lensUnitCostWei = none := by decide
example : assetmesh_lensAcceptOwner assetmesh_lensInit 0 = none := by decide
end LeanVerify
