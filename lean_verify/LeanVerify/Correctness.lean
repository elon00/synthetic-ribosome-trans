import LeanVerify.Security
namespace LeanVerify
theorem synthetic_ribosome_trans_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : synthetic_ribosome_transMint st amt val = some st') :
    st'.totalSupply <= synthetic_ribosome_transMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold synthetic_ribosome_transMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem synthetic_ribosome_trans_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : synthetic_ribosome_transMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold synthetic_ribosome_transMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
