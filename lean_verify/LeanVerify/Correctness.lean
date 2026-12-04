import LeanVerify.Security
namespace LeanVerify
theorem cermet_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cermetMint st amt val = some st') :
    st'.totalSupply <= cermetMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cermetMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cermet_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cermetMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cermetMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
