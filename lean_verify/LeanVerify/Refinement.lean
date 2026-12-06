import LeanVerify.Correctness
namespace LeanVerify
def synthetic_prion_propagateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synthetic_prion_propagateMint synthetic_prion_propagateInit 2 (2 * synthetic_prion_propagateUnitCostWei)).isSome = true := by decide
example : synthetic_prion_propagateMint { synthetic_prion_propagateInit with locked := 2 } 1 synthetic_prion_propagateUnitCostWei = none := by decide
example : synthetic_prion_propagateAcceptOwner synthetic_prion_propagateInit 0 = none := by decide
end LeanVerify
