# The Story Behind TrustBank

## 1. Introduction

TrustBank is a South Indian bank founded in 1998
in Chennai.

It has 12 branches in cities such as:
- Chennai
- Coimbatore
- Madurai
- Bengaluru
- Hyderabad
- Kochi
- Tiruchirappalli

Until 2024, branch managers sent monthly Excel
reports to the head office.

The reports were difficult to manage because
the data was not matching between branches.

In mid-2024, TrustBank moved its data
into a MySQL database.

Now, analysts can use SQL to understand
the bank's data.

## 2. How Customer Data Is Stored

Let's understand using Priya's example.

Priya is a software engineer living in Bengaluru.

### Step 1 – Branch
Priya visits TrustBank Jayanagar.
The branch information is stored in
the branches table.

### Step 2 – Customer
Priya opens an account with the bank.
Her personal information is stored
in the customers table.

### Step 3 – Accounts
She opens a Savings Account and an FD.
Both account details are stored
in the accounts table.

### Step 4 – Transactions
Priya receives her salary through NEFT.
She pays rent using UPI and withdraws cash
from an ATM.

Each money movement is stored as a new row
in the transactions table.

### Step 5 – Loan
Priya takes a personal loan.
The loan details are stored
in the loans table.

### Step 6 – Cards
She has a debit card and a credit card.
Their details are stored in the cards table.

## 3. TrustBank Database Tables

TrustBank uses six main tables:

1. branches
2. customers
3. accounts
4. transactions
5. loans
6. cards

These tables are connected using primary keys
and foreign keys.

## 4. Why Are Tables Connected?

If all customer information and transaction details
were stored in one large table, the same information
would be repeated many times.

This can create duplicate data and mistakes.

Instead, information is separated into different
tables and connected using keys.

This process is called Normalisation.

## 5. Real-World Data Issues

TrustBank has some data quality problems:

- Old transaction channel codes.
- Different spellings of city names.
- Duplicate customer records with the same PAN.
- Some overdue loans incorrectly marked as NPA.
- Transactions with zero or negative amounts.
- Transactions with future dates.

An analyst must identify these problems
using SQL instead of deleting data blindly.

## 6. Questions Asked by Bank Leadership

### CFO
How much money does the bank hold?
What is the CASA share?

### Chief Risk Officer
Which branch has the worst loan quality?
Are any bad loans incorrectly tagged?

### Head of Retail
How many accounts have become dormant?

### CEO
Are customers using UPI more?
Which branches have the highest UPI activity?

## 7. Conclusion

The TrustBank database helps the bank
manage customer, account, transaction,
loan and card information.

SQL helps analysts retrieve information,
identify data quality issues and answer
business questions.