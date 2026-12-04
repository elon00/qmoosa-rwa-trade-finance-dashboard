import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_rwa_trade_finance_dashboardInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_rwa_trade_finance_dashboardMint qmoosa_rwa_trade_finance_dashboardInit 2 (2 * qmoosa_rwa_trade_finance_dashboardUnitCostWei)).isSome = true := by decide
example : qmoosa_rwa_trade_finance_dashboardMint { qmoosa_rwa_trade_finance_dashboardInit with locked := 2 } 1 qmoosa_rwa_trade_finance_dashboardUnitCostWei = none := by decide
example : qmoosa_rwa_trade_finance_dashboardAcceptOwner qmoosa_rwa_trade_finance_dashboardInit 0 = none := by decide
end LeanVerify
