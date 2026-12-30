-- DAY 07 SQL PRACTICE
-- BANK DATABASE

-- Q1. Display all branches
SELECT *
FROM Branches;

-- Q2. Display customer ID, first name and city
SELECT Customer_ID, First_Name, City
FROM Customers;

-- Q3. Find all customers from Coimbatore
SELECT *
FROM Customers
WHERE City = 'Coimbatore';

-- Q4. Find all active accounts
SELECT *
FROM Accounts
WHERE Status = 'Active';

-- Q5. Display all Fixed Deposit accounts
SELECT *
FROM Accounts
WHERE Account_Type = 'Fixed Deposit';

-- Q6. Find accounts with balance above 100000
SELECT *
FROM Accounts
WHERE Balance > 100000;

-- Q7. Display five highest account balances
SELECT *
FROM Accounts
ORDER BY Balance DESC
LIMIT 5;

-- Q8. Find customers whose phone number is missing
SELECT *
FROM Customers
WHERE Phone_Number IS NULL;

-- Q9. Display unique account types
SELECT DISTINCT Account_Type
FROM Accounts;

-- Q10. Find debit transactions above 5000
SELECT *
FROM Transactions
WHERE Transaction_Type = 'Debit'
AND Amount > 5000;