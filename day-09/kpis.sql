USE paywave;

-- 1. Find failed transactions that still have cashback
SELECT
    txn_id,
    user_id,
    amount,
    status,
    cashback
FROM transactions
WHERE status <> 'Success'
  AND cashback > 0;

-- 2. Count failed transactions that have cashback
SELECT
    COUNT(*) AS failed_transactions_with_cashback
FROM transactions
WHERE status <> 'Success'
  AND cashback > 0;

-- 3. Find missing user city values
SELECT
    COUNT(*) AS users_with_null_city
FROM users
WHERE city IS NULL OR TRIM(city) = '';

-- 4. Check different city spellings in users
SELECT
    city,
    COUNT(*) AS user_count
FROM users
GROUP BY city
ORDER BY user_count DESC;

-- 5. Check city spellings after removing spaces and case differences
SELECT
    LOWER(TRIM(city)) AS standard_city,
    COUNT(*) AS user_count
FROM users
WHERE city IS NOT NULL
GROUP BY LOWER(TRIM(city))
ORDER BY user_count DESC;

-- 6. Find merchant category spelling variations
SELECT
    category,
    COUNT(*) AS merchant_count
FROM merchants
GROUP BY category
ORDER BY category;

-- 7. Identify possible duplicate transaction postings
-- These are candidates for review, not confirmed duplicates.
SELECT
    user_id,
    merchant_id,
    amount,
    DATE(txn_time) AS transaction_date,
    COUNT(*) AS transaction_count,
    GROUP_CONCAT(txn_id ORDER BY txn_id) AS transaction_ids
FROM transactions
GROUP BY
    user_id,
    merchant_id,
    amount,
    DATE(txn_time)
HAVING COUNT(*) > 1
ORDER BY transaction_count DESC;

-- 8. Standardize all merchant categories into 8 categories
SELECT
    merchant_id,
    merchant_name,
    category AS original_category,
    CASE
        WHEN LOWER(TRIM(category)) IN ('food', 'food & dining')
            THEN 'Food & Dining'
        WHEN LOWER(TRIM(category)) IN ('grocery', 'groceries')
            THEN 'Grocery'
        WHEN LOWER(TRIM(category)) = 'shopping'
            THEN 'Shopping'
        WHEN LOWER(TRIM(category)) IN ('travel', 'travels')
            THEN 'Travel'
        WHEN LOWER(TRIM(category)) = 'education'
            THEN 'Education'
        WHEN LOWER(TRIM(category)) = 'pharmacy'
            THEN 'Pharmacy'
        WHEN LOWER(TRIM(category)) = 'fuel'
            THEN 'Fuel'
        WHEN LOWER(TRIM(category)) = 'entertainment'
            THEN 'Entertainment'
        ELSE 'Other / Review'
    END AS standard_category
FROM merchants
ORDER BY standard_category, merchant_name;