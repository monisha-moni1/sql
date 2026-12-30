
USE paywave;

-- Q1. Top 10 merchants by successful GMV
SELECT
    m.merchant_id,
    m.merchant_name,
    m.category,
    COUNT(t.txn_id) AS successful_transactions,
    ROUND(SUM(t.amount), 2) AS total_gmv
FROM merchants m
JOIN transactions t
    ON m.merchant_id = t.merchant_id
WHERE t.status = 'Success'
GROUP BY m.merchant_id, m.merchant_name, m.category
ORDER BY total_gmv DESC
LIMIT 10;


-- Q2. Suspicious merchants with at least 30 successful transactions
SELECT
    m.merchant_id,
    m.merchant_name,
    COUNT(t.txn_id) AS successful_transactions,
    ROUND(SUM(t.amount), 2) AS successful_gmv
FROM merchants m
JOIN transactions t
    ON m.merchant_id = t.merchant_id
WHERE t.status = 'Success'
GROUP BY m.merchant_id, m.merchant_name
HAVING COUNT(t.txn_id) >= 30
ORDER BY successful_transactions DESC;


-- Q2A. Transaction type breakdown for merchants with at least 30 successes
SELECT
    m.merchant_id,
    m.merchant_name,
    t.txn_type,
    COUNT(*) AS type_transaction_count,
    ROUND(SUM(t.amount), 2) AS type_gmv
FROM merchants m
JOIN transactions t
    ON m.merchant_id = t.merchant_id
WHERE t.status = 'Success'
  AND m.merchant_id IN (
      SELECT merchant_id
      FROM transactions
      WHERE status = 'Success'
      GROUP BY merchant_id
      HAVING COUNT(*) >= 30
  )
GROUP BY m.merchant_id, m.merchant_name, t.txn_type
ORDER BY m.merchant_name, type_transaction_count DESC;


-- Q3. Monthly refund trend by refund reason
SELECT
    DATE_FORMAT(r.refund_date, '%Y-%m') AS refund_month,
    r.reason,
    COUNT(*) AS refund_count,
    ROUND(SUM(r.refund_amount), 2) AS total_refund_amount
FROM refunds r
GROUP BY DATE_FORMAT(r.refund_date, '%Y-%m'), r.reason
ORDER BY refund_month, total_refund_amount DESC;


-- Q4. Possible duplicate postings using SELF JOIN
-- Candidate rule: same user, merchant, amount, within 5 minutes.
SELECT
    t1.txn_id AS first_txn_id,
    t2.txn_id AS possible_duplicate_txn_id,
    t1.user_id,
    t1.merchant_id,
    t1.amount,
    t1.txn_time AS first_txn_time,
    t2.txn_time AS second_txn_time,
    TIMESTAMPDIFF(MINUTE, t1.txn_time, t2.txn_time) AS minutes_apart
FROM transactions t1
JOIN transactions t2
    ON t1.user_id = t2.user_id
   AND t1.merchant_id = t2.merchant_id
   AND t1.amount = t2.amount
   AND t1.txn_id < t2.txn_id
   AND t2.txn_time >= t1.txn_time
   AND t2.txn_time <= DATE_ADD(t1.txn_time, INTERVAL 5 MINUTE)
WHERE t1.status = 'Success'
  AND t2.status = 'Success'
ORDER BY t1.user_id, t1.txn_time;


-- Q4A. Potential inflated GMV from the later transaction in each pair
-- This is an estimate based on the candidate rule above.
SELECT
    COUNT(*) AS possible_duplicate_pairs,
    ROUND(SUM(t2.amount), 2) AS possible_inflated_gmv
FROM transactions t1
JOIN transactions t2
    ON t1.user_id = t2.user_id
   AND t1.merchant_id = t2.merchant_id
   AND t1.amount = t2.amount
   AND t1.txn_id < t2.txn_id
   AND t2.txn_time >= t1.txn_time
   AND t2.txn_time <= DATE_ADD(t1.txn_time, INTERVAL 5 MINUTE)
WHERE t1.status = 'Success'
  AND t2.status = 'Success';


-- Q5. Refund anomalies: refund greater than transaction amount
SELECT
    r.refund_id,
    r.txn_id,
    t.amount AS transaction_amount,
    r.refund_amount,
    r.refund_date,
    t.txn_time
FROM refunds r
JOIN transactions t
    ON r.txn_id = t.txn_id
WHERE r.refund_amount > t.amount
   OR r.refund_date < DATE(t.txn_time)
ORDER BY r.refund_date;


-- Q5A. Total refunds exceeding original transaction amount
SELECT
    r.txn_id,
    t.amount AS transaction_amount,
    ROUND(SUM(r.refund_amount), 2) AS total_refunded
FROM refunds r
JOIN transactions t
    ON r.txn_id = t.txn_id
GROUP BY r.txn_id, t.amount
HAVING SUM(r.refund_amount) > t.amount;


-- Q6. Users whose first successful transaction happened before signup
SELECT
    u.user_id,
    u.full_name,
    u.signup_date,
    MIN(t.txn_time) AS first_successful_transaction
FROM users u
JOIN transactions t
    ON u.user_id = t.user_id
WHERE t.status = 'Success'
GROUP BY u.user_id, u.full_name, u.signup_date
HAVING DATE(MIN(t.txn_time)) < u.signup_date
ORDER BY first_successful_transaction;


-- Q7. Campaign retention:
-- Cohort signup on or before 31 October 2025.
-- Retained = at least one successful transaction 31-60 days after signup,
-- and that transaction occurred by 31 October 2025.
SELECT
    COALESCE(c.campaign_name, 'Organic / No Campaign') AS signup_campaign,
    COUNT(*) AS eligible_signups,
    SUM(
        CASE WHEN EXISTS (
            SELECT 1
            FROM transactions t
            WHERE t.user_id = u.user_id
              AND t.status = 'Success'
              AND DATEDIFF(DATE(t.txn_time), u.signup_date)
                  BETWEEN 31 AND 60
              AND t.txn_time < '2025-11-01'
        ) THEN 1 ELSE 0 END
    ) AS retained_users,
    ROUND(
        SUM(
            CASE WHEN EXISTS (
                SELECT 1
                FROM transactions t
                WHERE t.user_id = u.user_id
                  AND t.status = 'Success'
                  AND DATEDIFF(DATE(t.txn_time), u.signup_date)
                      BETWEEN 31 AND 60
                  AND t.txn_time < '2025-11-01'
            ) THEN 1 ELSE 0 END
        ) * 100.0 / COUNT(*),
        2
    ) AS retention_percentage
FROM users u
LEFT JOIN campaigns c
    ON u.signup_campaign = c.campaign_id
WHERE u.signup_date <= '2025-10-31'
GROUP BY u.signup_campaign, c.campaign_name
ORDER BY retention_percentage DESC;


-- Q7A. FIRST100 campaign cost per retained user
WITH first100_retained AS (
    SELECT
        u.user_id
    FROM users u
    WHERE u.signup_campaign = (
        SELECT campaign_id
        FROM campaigns
        WHERE campaign_name = 'FIRST100 Welcome Bonus'
    )
      AND u.signup_date <= '2025-10-31'
      AND EXISTS (
          SELECT 1
          FROM transactions t
          WHERE t.user_id = u.user_id
            AND t.status = 'Success'
            AND DATEDIFF(DATE(t.txn_time), u.signup_date)
                BETWEEN 31 AND 60
            AND t.txn_time < '2025-11-01'
      )
),
first100_cost AS (
    SELECT
        ROUND(SUM(t.cashback), 2) AS total_campaign_cashback
    FROM transactions t
    WHERE t.campaign_id = (
        SELECT campaign_id
        FROM campaigns
        WHERE campaign_name = 'FIRST100 Welcome Bonus'
    )
      AND t.txn_time < '2025-11-01'
)
SELECT
    (SELECT COUNT(*) FROM first100_retained) AS retained_users,
    fc.total_campaign_cashback,
    ROUND(
        fc.total_campaign_cashback /
        NULLIF((SELECT COUNT(*) FROM first100_retained), 0),
        2
    ) AS cost_per_retained_user
FROM first100_cost fc;


-- Q8. Referral analysis using SELF JOIN
SELECT
    referrer.user_id AS referrer_id,
    referrer.full_name AS referrer_name,
    COUNT(referred.user_id) AS users_referred
FROM users referrer
JOIN users referred
    ON referrer.user_id = referred.referred_by
GROUP BY referrer.user_id, referrer.full_name
ORDER BY users_referred DESC;


-- Q9. One-row-per-user summary using CTEs
WITH transaction_summary AS (
    SELECT
        user_id,
        COUNT(*) AS successful_txn_count,
        ROUND(SUM(amount), 2) AS successful_gmv,
        MIN(txn_time) AS first_successful_txn
    FROM transactions
    WHERE status = 'Success'
    GROUP BY user_id
),
refund_summary AS (
    SELECT
        t.user_id,
        ROUND(SUM(r.refund_amount), 2) AS total_refunds
    FROM transactions t
    JOIN refunds r
        ON t.txn_id = r.txn_id
    GROUP BY t.user_id
)
SELECT
    u.user_id,
    u.full_name,
    u.signup_date,
    c.campaign_name AS signup_campaign,
    u.referred_by,
    COALESCE(ts.successful_txn_count, 0) AS successful_txn_count,
    COALESCE(ts.successful_gmv, 0) AS successful_gmv,
    ts.first_successful_txn,
    COALESCE(rs.total_refunds, 0) AS total_refunds
FROM users u
LEFT JOIN campaigns c
    ON u.signup_campaign = c.campaign_id
LEFT JOIN transaction_summary ts
    ON u.user_id = ts.user_id
LEFT JOIN refund_summary rs
    ON u.user_id = rs.user_id
ORDER BY u.user_id;
