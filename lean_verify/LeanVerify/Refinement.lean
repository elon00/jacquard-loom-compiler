import LeanVerify.Correctness
namespace LeanVerify
def jacquard_loom_compilerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (jacquard_loom_compilerMint jacquard_loom_compilerInit 2 (2 * jacquard_loom_compilerUnitCostWei)).isSome = true := by decide
example : jacquard_loom_compilerMint { jacquard_loom_compilerInit with locked := 2 } 1 jacquard_loom_compilerUnitCostWei = none := by decide
example : jacquard_loom_compilerAcceptOwner jacquard_loom_compilerInit 0 = none := by decide
end LeanVerify
