import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_flashloan_dashboardSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_flashloan_dashboardMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
