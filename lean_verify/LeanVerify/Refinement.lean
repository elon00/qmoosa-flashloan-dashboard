import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_flashloan_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_flashloan_dashboardMint qmoosa_flashloan_dashboardInit 2 (2 * qmoosa_flashloan_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_flashloan_dashboardMint { qmoosa_flashloan_dashboardInit with locked := 2 } 1 qmoosa_flashloan_dashboardUnitCostWei = none := by decide
example : qmoosa_flashloan_dashboardAcceptOwner qmoosa_flashloan_dashboardInit 0 = none := by decide
end LeanVerify
