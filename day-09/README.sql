USE paywave;

-- 1. Transaction status mix: count and percentage
SELECT
    status,
    COUNT(*) AS transaction_count,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM transactions),
        2
    ) AS percentage
FROM transactions
GROUP BY status
ORDER BY transaction_count DESC;


-- 2. Successful GMV, payment count and average ticket by transaction type
SELECT
    txn_type,
    COUNT(*) AS successful_payment_count,
    ROUND(SUM(amount), 2) AS gmv,
    ROUND(AVG(amount), 2) AS average_ticket
FROM transactions
WHERE status = 'Success'
GROUP BY txn_type
ORDER BY gmv DESC;


-- 3. Monthly GMV and Monthly Active Users for 2025
SELECT
    DATE_FORMAT(txn_time, '%Y-%m') AS transaction_month,
    ROUND(SUM(amount), 2) AS monthly_gmv,
    COUNT(DISTINCT user_id) AS monthly_active_users
FROM transactions
WHERE status = 'Success'
  AND txn_time >= '2025-01-01'
  AND txn_time < '2026-01-01'
GROUP BY DATE_FORMAT(txn_time, '%Y-%m')
ORDER BY transaction_month;


-- 4. GMV by standardized merchant category
SELECT
    CASE
        WHEN LOWER(TRIM(m.category)) IN ('food', 'food & dining')
            THEN 'Food & Dining'
        WHEN LOWER(TRIM(m.category)) IN ('grocery', 'groceries')
            THEN 'Grocery'
        WHEN LOWER(TRIM(m.category)) = 'shopping'
            THEN 'Shopping'
        WHEN LOWER(TRIM(m.category)) IN ('travel', 'travels')
            THEN 'Travel'
        WHEN LOWER(TRIM(m.category)) = 'education'
            THEN 'Education'
        WHEN LOWER(TRIM(m.category)) = 'pharmacy'
            THEN 'Pharmacy'
        WHEN LOWER(TRIM(m.category)) = 'fuel'
            THEN 'Fuel'
        WHEN LOWER(TRIM(m.category)) = 'entertainment'
            THEN 'Entertainment'
        ELSE 'Other / Review'
    END AS standard_category,
    ROUND(SUM(t.amount), 2) AS category_gmv,
    COUNT(*) AS successful_transactions
FROM transactions t
JOIN merchants m
    ON t.merchant_id = m.merchant_id
WHERE t.status = 'Success'
GROUP BY standard_category
ORDER BY category_gmv DESC;


-- 5. User count by KYC level
SELECT
    kyc_level,
    COUNT(*) AS total_users
FROM users
GROUP BY kyc_level
ORDER BY total_users DESC;


-- 6. User count by device OS
SELECT
    device_os,
    COUNT(*) AS total_users
FROM users
GROUP BY device_os
ORDER BY total_users DESC;


-- 7. Average user age by device OS
SELECT
    device_os,
    ROUND(
        AVG(TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())),
        1
    ) AS average_age,
    COUNT(*) AS total_users
FROM users
WHERE date_of_birth IS NOT NULL
GROUP BY device_os
ORDER BY average_age DESC;


-- 8. Five worst bank-weeks by transaction failure rate
-- Include only bank-weeks with at least 25 attempts.
SELECT
    bank_partner,
    YEARWEEK(txn_time, 3) AS bank_week,
    COUNT(*) AS total_attempts,
    SUM(CASE WHEN status <> 'Success' THEN 1 ELSE 0 END)
        AS failed_attempts,
    ROUND(
        SUM(CASE WHEN status <> 'Success' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS failure_rate_percentage
FROM transactions
GROUP BY
    bank_partner,
    YEARWEEK(txn_time, 3)
HAVING COUNT(*) >= 25
ORDER BY failure_rate_percentage DESC
LIMIT 5;


-- 9. Cashback given by campaign
SELECT
    COALESCE(c.campaign_name, 'No Campaign / Organic') AS campaign_name,
    COUNT(t.txn_id) AS transaction_count,
    ROUND(SUM(t.cashback), 2) AS total_cashback
FROM transactions t
LEFT JOIN campaigns c
    ON t.campaign_id = c.campaign_id
GROUP BY c.campaign_id, c.campaign_name
ORDER BY total_cashback DESC;


-- 10. Monthly user signups by campaign
-- NULL signup_campaign is treated as Organic.
SELECT
    DATE_FORMAT(u.signup_date, '%Y-%m') AS signup_month,
    COALESCE(c.campaign_name, 'Organic') AS signup_source,
    COUNT(*) AS signup_count
FROM users u
LEFT JOIN campaigns c
    ON u.signup_campaign = c.campaign_id
WHERE u.signup_date >= '2025-01-01'
  AND u.signup_date < '2026-01-01'
GROUP BY
    DATE_FORMAT(u.signup_date, '%Y-%m'),
    u.signup_campaign,
    c.campaign_name
ORDER BY signup_month, signup_count DESC;