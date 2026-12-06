import LeanVerify.Invariants
namespace LeanVerify
theorem synthetic_prion_propagate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synthetic_prion_propagateMint st amt val = none := by
  simp [synthetic_prion_propagateMint, hLock]

theorem synthetic_prion_propagate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synthetic_prion_propagateUnitCostWei) : synthetic_prion_propagateMint st amt val = none := by
  unfold synthetic_prion_propagateMint
  simp [Nat.not_le_of_lt hUnder]

theorem synthetic_prion_propagate_zero_owner_rejected (st : ContractState) :
    synthetic_prion_propagateAcceptOwner st 0 = none := by
  simp [synthetic_prion_propagateAcceptOwner]
end LeanVerify
