#Query1: Top 5 funds BY AUM
SELECT scheme_name, aum_crore
FROM fact_performance
ORDER BY aum_crore DESC
LIMIT 5;

#QUERY2:Average NAV per fund
SELECT amfi_code, AVG(nav) AS avg_nav
FROM fact_nav
GROUP BY amfi_code;

#Query3:Monthly average NAV
SELECT substr(date,1,7) AS month, AVG(nav)
AS avg_nav
FROM fact(nav)
GROUP BY month;

#Query4:Transactions by state
SELECT state,COUNT(*) AS txn_count
FROM fact_transactions
GROUP BY state
ORDER BY txn_count DESC;

#Query 5: Funds with expense ratio<1%
SELECT scheme_name, expense_ratio_pct
FROM fact_performance
WHERE expense_ratio_pct < 1;

#Query6:Average investment by transaction type
SELECT transaction_type , AVG(amount_inr)
FROM fact_transactions
GROUP BY transaction_type;

#Query 7:Total SIP Investments:
SELECT SUM(amount_inr)
FROM fact_transactions
WHERE transaction_type = 'SIP';

#Query 8:
SELECT kyc_status, COUNT(*)
FROM fact_transactions
GROUP BY kyc_status;

#Query 9: Highest 5Y return funds:
SELECT scheme_name, return_5yr_pct
FROM fact_perfromance
ORDER BY return_5yr_pct DESC
LIMIT 5;

#Query 10: Average annual income by city tier
SELECT city_tier , AVG(annual_income_lakh)
FROM fact_transactions
GROUP BY city_tier;


