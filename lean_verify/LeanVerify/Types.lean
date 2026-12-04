-- Grounded in qmoosa-rwa-trade-finance-dashboard (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_trade_finance_dashboardUnitCostWei : Nat := 100000
def qmoosa_rwa_trade_finance_dashboardMaxCap : Nat := 10000
def qmoosa_rwa_trade_finance_dashboardDecimals : Nat := 18
inductive QmoosaRwaTradeFinanceDashboardErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
