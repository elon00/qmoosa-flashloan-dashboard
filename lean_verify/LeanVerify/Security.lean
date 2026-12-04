import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_flashloan_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_flashloan_dashboardMint st amt val = none := by
  simp [qmoosa_flashloan_dashboardMint, hLock]

theorem qmoosa_flashloan_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_flashloan_dashboardUnitCostWei) : qmoosa_flashloan_dashboardMint st amt val = none := by
  unfold qmoosa_flashloan_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_flashloan_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_flashloan_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_flashloan_dashboardAcceptOwner]
end LeanVerify
