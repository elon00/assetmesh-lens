-- Grounded in assetmesh-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetmesh_lensUnitCostWei : Nat := 100000
def assetmesh_lensMaxCap : Nat := 10000
def assetmesh_lensDecimals : Nat := 18
inductive AssetmeshLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
