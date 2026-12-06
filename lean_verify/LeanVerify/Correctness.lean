import LeanVerify.Security
namespace LeanVerify
theorem synthetic_prion_propagate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : synthetic_prion_propagateMint st amt val = some st') :
    st'.totalSupply <= synthetic_prion_propagateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold synthetic_prion_propagateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem synthetic_prion_propagate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : synthetic_prion_propagateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold synthetic_prion_propagateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
