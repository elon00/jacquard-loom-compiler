import LeanVerify.Invariants
namespace LeanVerify
theorem jacquard_loom_compiler_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : jacquard_loom_compilerMint st amt val = none := by
  simp [jacquard_loom_compilerMint, hLock]

theorem jacquard_loom_compiler_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * jacquard_loom_compilerUnitCostWei) : jacquard_loom_compilerMint st amt val = none := by
  unfold jacquard_loom_compilerMint
  simp [Nat.not_le_of_lt hUnder]

theorem jacquard_loom_compiler_zero_owner_rejected (st : ContractState) :
    jacquard_loom_compilerAcceptOwner st 0 = none := by
  simp [jacquard_loom_compilerAcceptOwner]
end LeanVerify
