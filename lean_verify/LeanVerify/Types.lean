-- Grounded in jacquard-loom-compiler (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def jacquard_loom_compilerUnitCostWei : Nat := 100000
def jacquard_loom_compilerMaxCap : Nat := 10000
def jacquard_loom_compilerDecimals : Nat := 18
inductive JacquardLoomCompilerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
