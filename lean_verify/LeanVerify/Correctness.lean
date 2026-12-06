import LeanVerify.Security
namespace LeanVerify
theorem jacquard_loom_compiler_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : jacquard_loom_compilerMint st amt val = some st') :
    st'.totalSupply <= jacquard_loom_compilerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold jacquard_loom_compilerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem jacquard_loom_compiler_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : jacquard_loom_compilerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold jacquard_loom_compilerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
