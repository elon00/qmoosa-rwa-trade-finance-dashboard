import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_trade_finance_dashboard_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_trade_finance_dashboardMint st amt val = none := by
  simp [qmoosa_rwa_trade_finance_dashboardMint, hLock]

theorem qmoosa_rwa_trade_finance_dashboard_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_trade_finance_dashboardUnitCostWei) : qmoosa_rwa_trade_finance_dashboardMint st amt val = none := by
  unfold qmoosa_rwa_trade_finance_dashboardMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_trade_finance_dashboard_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_trade_finance_dashboardAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_trade_finance_dashboardAcceptOwner]
end LeanVerify
