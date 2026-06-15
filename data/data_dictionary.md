Data Dictionary for Capstone project

1.Fund Master(01_fund_master.csv)
amfi_code         -     Integer  - Unique scheme identifier
fund_house        -     String   - Mutual fund company
scheme_name       -     String   - Scheme name
category          -     String   - Fund category
sub_category      -     String   - Detailed Category
expense_ratio_pct -     Float    - Annual expense ratio


2. Nav History(02_nav_history.csv)
amfi_code   - Integer  - Fund identifier
date        - Date     - NAV date
nav         - Float    - Net Asset Value


3. Scheme Performance(07_scheme_performance.csv)
return_1yr_pct  - Float  - 1-year return
return_3yr_pct  - Float  - 3-year CAGR
return_5yr_pct  - Float  - 5-year CAGR
sharpe_ratio    - Float  - Risk-adjusted return
beta            - Float  - Market sensitivity
alpha           - Float  - Excess return


4. Investor Transactions(08_investor_transactions.csv)
investor_id       - String    -Unique ID
transaction_date  - Date      -Transaction date
transaction_type  - String    - SIP / Lumpsum / Redemption
amount_inr        - Integer   - Transaction amount
state             - String    - Investor state
city              - String    - Investor city
city_tier         - String    -Tier 1/2/3 city