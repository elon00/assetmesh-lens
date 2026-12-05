import LeanVerify.Invariants
namespace LeanVerify
theorem assetmesh_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetmesh_lensMint st amt val = none := by
  simp [assetmesh_lensMint, hLock]

theorem assetmesh_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetmesh_lensUnitCostWei) : assetmesh_lensMint st amt val = none := by
  unfold assetmesh_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetmesh_lens_zero_owner_rejected (st : ContractState) :
    assetmesh_lensAcceptOwner st 0 = none := by
  simp [assetmesh_lensAcceptOwner]
end LeanVerify
