use trustbank;

-- total balance across all branches -- 

select sum( current_balance) as total_balance from accounts;
select current_balance from accounts;
-- number of account records
select count(*)from accounts;

-- count of non null/unique non null customer 
select count(distinct customer_id) from customer;
-- highest and lowest account balance
select max(current_balance)as highest_balance, min(current_balance) as lowest_balance from accounts;

-- overall summary of accounts--> total balance ,account type,total account ,status wiseaccount
select status, count(*) from accounts group by status;

-- total balance by account type 
select account_type, sum (current_blancce) from accounts group by account_type;

-- transaction type and total transaction
select distinct txn_type,count(*) from transactions group by txn_type;

select count(distinct channel) as no_of_channel from transactions;

-- Compare debit and credit transactions across different channels
SELECT channel,transaction_type,COUNT(*) AS total_transactions,SUM(amount) AS total_amount FROM transactionsWHERE transaction_type IN ('debit', 'credit') GROUP BY channel, transaction_type;

-- Account types having total balance greater than ₹10 lakh
SELECT account_type,SUM(current_balance) AS total_balance FROM accounts GROUP BY account_type HAVING SUM(current_balance) > 1000000;

-- Active accounts having more than 100 accounts per account type
SELECT account_type,COUNT(*) AS total_accounts FROM accounts WHERE status = 'active'GROUP BY account_type HAVING COUNT(*) > 100;

-- Classify account balances using CASE
SELECT account_id,current_balance,CASE WHEN current_balance >= 100000 THEN 'High Balance'WHEN current_balance >= 50000 THEN 'Medium Balance'ELSE 'Low Balance'END AS balance_categoryF ROM accounts;


