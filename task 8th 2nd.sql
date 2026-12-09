use companydb;
create table orders(
order_id int primary key,
customer_name varchar(50),
product_name varchar(30),
category varchar(30),
quantity int,
price decimal(10,2),
order_date date
);
INSERT INTO orders (order_id, customer_name, product_name, category, quantity, price, order_date)
VALUES
    (1001, 'Arun Kumar',     'Laptop',        'Electronics', 1, 55000.00, '2026-01-12'),
    (1002, 'Priya Sharma',   'Headphones',    'Electronics', 2,  2500.00, '2026-02-03'),
    (1003, 'Rahul Verma',    'Office Chair',  'Furniture',   1,  8500.00, '2026-02-18'),
    (1004, 'Sneha Reddy',    'Smartphone',    'Electronics', 1, 32000.00, '2026-03-07'),
    (1005, 'Vikram Singh',   'Study Table',   'Furniture',   1, 12000.00, '2026-04-21'),
    (1006, 'Divya Nair',     'Running Shoes', 'Fashion',     2,  3500.00, '2026-05-09'),
    (1007, 'Karthik Raja',   'Backpack',      'Fashion',     3,  1800.00, '2026-06-15'),
    (1008, 'Anjali Mehta',   'Bookshelf',     'Furniture',   2,  6500.00, '2026-08-02'),
    (1009, 'Mohammed Irfan', 'Smartwatch',    'Electronics', 1,  9000.00, '2026-10-26'),
    (1010, 'Lakshmi Iyer',   'Jeans',         'Fashion',     4,  2200.00, '2026-11-30');

SELECT * FROM orders;
select lower(customer_name)from orders;
select left(product_name,3)from orders;
select product_name,sum(quantity * price) from orders group by product_name;
select category,sum(quantity)from orders group by category;
select category, sum(quantity*price) from orders group by category having sum(quantity*price) > 50000;
select month(order_date),count(*) from orders group by month(order_date);
select max(price) from orders order by product_name desc ;