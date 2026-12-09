use companydb;
create table employes(
emp_id int primary key,
emp_name varchar(50),
department varchar(40),
salary decimal(10,2),
joining_date date,
city varchar(30)
);
INSERT INTO employes (emp_id, emp_name, department, salary, joining_date, city)
VALUES
    (101, 'Arun Kumar',     'IT',        65000.00, '2021-03-15', 'Chennai'),
    (102, 'Priya Sharma',   'HR',        48000.00, '2020-07-01', 'Mumbai'),
    (103, 'Rahul Verma',    'Finance',   72000.00, '2014-11-20', 'Delhi'),
    (104, 'Sneha Reddy',    'IT',        80000.00, '2022-01-10', 'Hyderabad'),
    (105, 'Vikram Singh',   'Sales',     45000.00, '2023-05-22', 'Pune'),
    (106, 'Divya Nair',     'Marketing', 55000.00, '2021-09-05', 'Bengaluru'),
    (107, 'Karthik Raja',   'IT',        58000.00, '2023-02-14', 'Chennai'),
    (108, 'Anjali Mehta',   'Finance',   68000.00, '2020-04-18', 'Mumbai'),
    (109, 'Mohammed Irfan', 'Sales',     52000.00, '2022-08-30', 'Bengaluru'),
    (110, 'Lakshmi Iyer',   'HR',        50000.00, '2018-12-03', 'Chennai');
select * from employes;
select upper(emp_name)from employes;
select year(joining_date)from employes;
select * from employes where joining_date > '2023-02-28';
select sum(salary) from employes group by department;
drop table employes;
select department, avg(salary) from employes group by department having avg(salary) >40000;
select department, sum(salary) from employes group by department having sum(salary) limit 1;