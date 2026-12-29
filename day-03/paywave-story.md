# Day 3 – PayWave Digital Wallet Business Story

## 1. Introduction

PayWave is a digital wallet application that allows users to make online payments, transfer money, recharge and pay bills.

This project focuses on the Chennai region and analyses transactions from January to December 2025.

## 2. Project Details

- Project Name: PayWave Digital Wallet
- Region: Chennai
- Project Type: 1
- Dataset: T19
- Analysis Period: January – December 2025

## 3. Five Main Tables

### 1. Users
Stores wallet user information such as user ID, name, gender, city, signup date, KYC level and device operating system.

### 2. Merchants
Stores merchant information such as merchant ID, merchant name, category, city and onboarding date.

### 3. Transactions
Stores payment details such as transaction ID, user ID, merchant ID, transaction type, amount, date, status and cashback.

### 4. Campaigns
Stores promotional offer details such as campaign name, start date, end date, cashback percentage and maximum cashback.

### 5. Refunds
Stores refund information such as refund ID, transaction ID, refund amount, refund date and refund reason.

## 4. How the Business Works

1. A user registers on the PayWave application.
2. The user adds money to their wallet.
3. The user makes payments to merchants or transfers money to another user.
4. PayWave records each payment in the transactions table.
5. Users may receive cashback through campaigns.
6. If a payment needs to be refunded, the refund details are stored in the refunds table.

## 5. Purpose of Data Analysis

A data analyst can use this data to understand:
- Total successful transactions.
- Monthly transaction trends.
- Popular merchant categories.
- Cashback campaign performance.
- Failed and pending transactions.
- Refund amounts and reasons.
- User registration and KYC patterns.

## 6. Conclusion

The PayWave database helps the company understand customer payment behaviour, merchant performance, campaign effectiveness and refund activities. SQL can be used to analyse these details and support business decisions.