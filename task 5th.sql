use companydb;
create table transactions(
transaction_id int primary key,
customer_name varchar(50),
account_type varchar(30),
transaction_type varchar(20),
amount decimal(10,2),
transaction_date date,
branch varchar(30)
);
INSERT INTO transactions (transaction_id, customer_name, account_type,amount, transaction_date, branch)
VALUES
    (1, 'Arun Kumar',   'Savings',10000.00, '2026-11-03', 'T Nagar'),
    (2, 'Priya Sharma', 'Current', 8500.00,'2026-11-10', 'Anna Nagar'),
    (3, 'Rahul Verma',  'Salary',  12000.00,'2026-11-18', 'Adyar'),
    (4, 'Sneha Reddy',  'Savings', 18000.00,'2026-11-25', 'T Nagar'),
    (5, 'Karthik Raja', 'Current', 13000.00,'2026-12-02', 'Velachery'),
    (6, 'Divya Nair',   'Salary',  7600.00,'2026-12-08', 'Anna Nagar');
drop table transactions;
select upper(customer_name) from transactions;
select month(transaction_date),year(transaction_date) from transactions group by transaction_date;
select * from transactions;
select * from transactions where amount>10000;
 select branch,sum(amount) from transactions group by branch order by sum(amount)desc;
 select branch, sum(amount)  from transactions group by branch having sum(amount)>15000;
 SELECT transaction_type,COUNT(*) FROM transactions GROUP BY transaction_type;
 ALTER TABLE transactions
ADD transaction_type VARCHAR(20);

UPDATE transactions SET transaction_type = 'Deposit'    WHERE transaction_id = 1;
UPDATE transactions SET transaction_type = 'Withdrawal' WHERE transaction_id = 2;
UPDATE transactions SET transaction_type = 'Deposit'    WHERE transaction_id = 3;
UPDATE transactions SET transaction_type = 'Withdrawal' WHERE transaction_id = 4;
UPDATE transactions SET transaction_type = 'Deposit'    WHERE transaction_id = 5;
UPDATE transactions SET transaction_type = 'Deposit'    WHERE transaction_id = 6;
select * from transactions;
 select branch,sum(amount) from transactions group by branch order by sum(amount)desc limit 1 ;
 select * from transactions where customer_name like '%r';

 


