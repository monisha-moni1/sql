-- ==========================================
-- DAY 08 HOME TASK
-- PAYWAVE DATABASE SCHEMA
-- Chennai - Type 1 - T19
-- ==========================================

CREATE DATABASE IF NOT EXISTS paywave;

USE paywave;


-- ==========================================
-- 1. MERCHANTS TABLE
-- Parent table
-- ==========================================

CREATE TABLE merchants (
    merchant_id CHAR(5) PRIMARY KEY,
    merchant_name VARCHAR(100) NOT NULL,
    category VARCHAR(40) NOT NULL,
    city VARCHAR(40) NOT NULL,
    onboarded_on DATE NOT NULL,
    mdr_pct DECIMAL(5,2) DEFAULT 0.00,
    CONSTRAINT chk_merchant_mdr
        CHECK (mdr_pct BETWEEN 0 AND 100)
) ENGINE=InnoDB;


-- ==========================================
-- 2. CAMPAIGNS TABLE
-- Parent table
-- ==========================================

CREATE TABLE campaigns (
    campaign_id CHAR(5) PRIMARY KEY,
    campaign_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    cashback_pct DECIMAL(5,2) DEFAULT 0.00,
    max_cashback DECIMAL(12,2) DEFAULT 0.00,
    audience VARCHAR(40),
    CONSTRAINT chk_campaign_dates
        CHECK (end_date >= start_date),
    CONSTRAINT chk_campaign_cashback
        CHECK (cashback_pct BETWEEN 0 AND 100),
    CONSTRAINT chk_campaign_max_cashback
        CHECK (max_cashback >= 0)
) ENGINE=InnoDB;


-- ==========================================
-- 3. USERS TABLE
-- ==========================================

CREATE TABLE users (
    user_id CHAR(7) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender CHAR(1),
    date_of_birth DATE,
    city VARCHAR(40),
    signup_date DATE NOT NULL,
    kyc_level VARCHAR(20) NOT NULL,
    device_os VARCHAR(20),
    referred_by CHAR(7),
    signup_campaign CHAR(5),

    CONSTRAINT fk_users_referrer
        FOREIGN KEY (referred_by)
        REFERENCES users(user_id),

    CONSTRAINT fk_users_campaign
        FOREIGN KEY (signup_campaign)
        REFERENCES campaigns(campaign_id)
) ENGINE=InnoDB;


-- ==========================================
-- 4. TRANSACTIONS TABLE
-- ==========================================

CREATE TABLE transactions (
    txn_id BIGINT PRIMARY KEY,
    user_id CHAR(7) NOT NULL,
    merchant_id CHAR(5),
    txn_type VARCHAR(30) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    txn_time DATETIME NOT NULL,
    status VARCHAR(15) NOT NULL,
    bank_partner VARCHAR(40) NOT NULL,
    cashback DECIMAL(12,2) DEFAULT 0.00,
    campaign_id CHAR(5),

    CONSTRAINT fk_txn_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id),

    CONSTRAINT fk_txn_merchant
        FOREIGN KEY (merchant_id)
        REFERENCES merchants(merchant_id),

    CONSTRAINT fk_txn_campaign
        FOREIGN KEY (campaign_id)
        REFERENCES campaigns(campaign_id),

    CONSTRAINT chk_txn_amount
        CHECK (amount > 0),

    CONSTRAINT chk_txn_cashback
        CHECK (cashback >= 0)
) ENGINE=InnoDB;


-- ==========================================
-- 5. REFUNDS TABLE
-- ==========================================

CREATE TABLE refunds (
    refund_id CHAR(9) PRIMARY KEY,
    txn_id BIGINT NOT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    refund_date DATE NOT NULL,
    reason VARCHAR(60) NOT NULL,

    CONSTRAINT fk_refund_txn
        FOREIGN KEY (txn_id)
        REFERENCES transactions(txn_id),

    CONSTRAINT chk_refund_amount
        CHECK (refund_amount > 0)
) ENGINE=InnoDB;


-- ==========================================
-- CHECK TABLE CREATION
-- ==========================================

SHOW TABLES;

USE paywave;

SELECT COUNT(*) AS total_merchants
FROM merchants;

SELECT COUNT(*) AS total_campaigns
FROM campaigns;

SELECT COUNT(*) AS total_users
FROM users;

SELECT COUNT(*) AS total_transactions
FROM transactions;

SELECT COUNT(*) AS total_refunds
FROM refunds;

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
    txn_time
FROM transactions
WHERE YEAR(txn_time) = 2025
AND MONTH(txn_time) = 3;