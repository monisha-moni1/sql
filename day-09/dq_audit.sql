-- ==========================================
-- DAY 08 HOME TASK
-- PAYWAVE CORE QUERIES
-- ==========================================

USE paywave;


-- ==========================================
-- QUERY 1
-- Find all successful transactions
-- WHERE with =
-- ==========================================

SELECT *
FROM transactions
WHERE status = 'Success';


-- ==========================================
-- QUERY 2
-- Find transactions between 500 and 5000
-- WHERE with BETWEEN
-- ==========================================

SELECT txn_id, user_id, amount, status
FROM transactions
WHERE amount BETWEEN 500 AND 5000;


-- ==========================================
-- QUERY 3
-- Find P2M, P2P and Recharge transactions
-- WHERE with IN
-- ==========================================

SELECT txn_id, txn_type, amount
FROM transactions
WHERE txn_type IN ('P2M', 'P2P', 'Recharge');


-- ==========================================
-- QUERY 4
-- Find bank partners starting with K
-- Also find transactions without campaign
-- LIKE and IS NULL
-- ==========================================

SELECT txn_id, bank_partner, campaign_id
FROM transactions
WHERE bank_partner LIKE 'K%'
AND campaign_id IS NULL;


-- ==========================================
-- QUERY 5
-- Find 10 largest transactions
-- ORDER BY and LIMIT
-- ==========================================

SELECT txn_id, user_id, amount
FROM transactions
ORDER BY amount DESC
LIMIT 10;


-- ==========================================
-- QUERY 6
-- Find 10 latest transactions
-- ORDER BY and LIMIT
-- ==========================================

SELECT txn_id, txn_time, status
FROM transactions
ORDER BY txn_time DESC
LIMIT 10;


-- ==========================================
-- QUERY 7
-- Display all unique merchant categories
-- DISTINCT
-- ==========================================

SELECT DISTINCT category
FROM merchants
ORDER BY category;


-- ==========================================
-- QUERY 8
-- Display all unique bank partners
-- DISTINCT
-- ==========================================

SELECT DISTINCT bank_partner
FROM transactions
ORDER BY bank_partner;


-- ==========================================
-- QUERY 9
-- Classify transactions by ticket size
-- CASE WHEN
-- ==========================================

SELECT
    txn_id,
    amount,
    CASE
        WHEN amount < 500 THEN 'Small Ticket'
        WHEN amount BETWEEN 500 AND 2000 THEN 'Medium Ticket'
        ELSE 'Large Ticket'
    END AS ticket_size
FROM transactions;


-- ==========================================
-- QUERY 10
-- Find transactions in March 2025
-- Date function
-- ==========================================

SELECT
    txn_id,
    amount,
    txn_datetime
FROM transactions
WHERE YEAR(txn_datetime) = 2025
AND MONTH(txn_datetime) = 3;