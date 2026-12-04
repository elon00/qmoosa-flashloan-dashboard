-- Grounded in qmoosa-flashloan-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_flashloan_dashboardUnitCostWei : Nat := 100000
def qmoosa_flashloan_dashboardMaxCap : Nat := 10000
def qmoosa_flashloan_dashboardDecimals : Nat := 18
inductive QmoosaFlashloanDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
