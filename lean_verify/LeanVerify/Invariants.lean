import LeanVerify.Transitions
namespace LeanVerify
def jacquard_loom_compilerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= jacquard_loom_compilerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
