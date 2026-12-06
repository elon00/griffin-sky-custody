import LeanVerify.Transitions
namespace LeanVerify
def griffin_sky_custodySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= griffin_sky_custodyMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
