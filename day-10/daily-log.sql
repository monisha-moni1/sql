# Day 10 – PayWave SQL Joins & Business Analysis

## Project
PayWave Digital Wallet – Chennai, Type 1, T19

## Objective
Analyze merchant performance, refunds, duplicate postings, campaign retention and customer referrals using SQL joins.

## SQL File
- joins.sql

## Business Questions

### Q1 – Top 10 Merchants by GMV
Run Q1 and record the top 10 merchant names and GMV.

**Finding:** [Enter finding]

**Recommendation:** Focus on high-performing merchants and understand their transaction patterns.

### Q2 – Suspicious Merchants
Identify merchants with at least 30 successful transactions.

**Finding:** [Enter finding]

**Recommendation:** Review unusual transaction patterns and high-volume merchant activity.

### Q3 – Monthly Refund Trend
Record the months and refund reasons with the highest refund amounts.

**Finding:** [Enter finding]

**Recommendation:** Investigate recurring refund reasons and work with merchants to reduce refund frequency.

### Duplicate Postings
Record the possible duplicate pairs and estimated inflated GMV.

**Finding:** [Enter finding]

**Recommendation:** Review matching transactions before classifying them as duplicate postings.

### Campaign Retention
Compare retention across signup campaigns and calculate FIRST100 cost per retained user.

**Finding:** [Enter finding]

**Recommendation:** Continue campaigns that generate retained users at a reasonable cost.

## Design Decisions
1. Successful transactions are used for GMV analysis.
2. LEFT JOIN retains users or transactions without campaign records.
3. SELF JOIN is used to compare records within the same table.
4. CTEs summarize transactions and refunds before joining to users.
5. Duplicate candidates are flagged for review, not automatically deleted.

## Tools
- MySQL
- MySQL Workbench
- GitHub