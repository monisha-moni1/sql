use trustbank;


-- Find the acc that are not closed
Select distinct status From accounts;
select * from accounts
where status in ('Active','Dormant');

select * from accounts
where status <> 'closed';

select * from accounts
where  not status = 'closed';

-- active savings/current
Select * from accounts
where status = 'active' and (account_type = 'savings' or account_type = 'current');

-- customers from cbe, chennai, madurai
-- accounts with balance 25k to 1L
select * from accounts
where  current_balance between 25000 and 100000
order by current_balance asc ;

-- accounts with not balance 25k to 1L
select * from accounts
where  current_balance not between 25000 and 100000
order by current_balance asc ;

-- find transactions during 2025
select * from transactions
where txn_datetime >='2025-01-01' and  txn_datetime <= '2025-12-31';

-- customer name starting with first name A
select first_name from customers
where first_name like 'A%';

-- name containing raj--

Select * from customers
where  FIRST_NAME like '%KUMAR%' OR  LAST_NAME like '%KUMAR%';

Select * from customers
where  FIRST_NAME ;

-- first name contains only 5 characters
select first_name from customers
where first_name like '_____';