# Day 09 – PayWave Data Quality Audit & KPI Analysis

## Project
PayWave Digital Wallet – Chennai Region (T19)

## Objective
To identify data quality issues and analyze business performance using SQL queries.

## Files
1. `dq_audit.sql` – Data quality checks.
2. `kpis.sql` – Business KPI analysis.

## Data Quality Audit
- Identified cashback on failed transactions.
- Checked missing and inconsistent city values.
- Identified merchant category spelling variations.
- Found possible duplicate transaction postings.
- Standardized merchant categories into 8 categories.

## Business KPIs
- Transaction status mix.
- Successful GMV and average ticket by transaction type.
- Monthly GMV and Monthly Active Users.
- Category-wise GMV.
- User distribution by KYC level and device OS.
- Average age by device OS.
- Five worst bank-weeks by failure rate.
- Cashback by campaign.
- Monthly user signups by campaign.

## Design Decisions
1. Used `status = 'Success'` for GMV calculations to exclude failed transactions.
2. Used `LEFT JOIN` for campaign analysis to retain transactions and signups without a campaign.
3. Used `CASE WHEN` to standardize merchant category variations.
4. Used `YEARWEEK(txn_time, 3)` for weekly bank performance analysis.

## Results
Run the SQL scripts in MySQL Workbench and record the important findings here.

## Tools
- MySQL
- MySQL Workbench
- GitHub