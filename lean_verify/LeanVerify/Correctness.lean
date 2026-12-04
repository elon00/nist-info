import LeanVerify.Security
namespace LeanVerify
theorem nist_info_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nist_infoMint st amt val = some st') :
    st'.totalSupply <= nist_infoMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nist_infoMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nist_info_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nist_infoMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nist_infoMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
