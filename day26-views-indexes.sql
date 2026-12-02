create database if not exists view_demo;
use view_demo;


create table users(
id int primary key,
name varchar(50),
phone varchar(20),
username varchar(50),
password varchar(50)
);

insert into users(id, name, phone,username, password) values 
(1, 'Ali', '0300-1112233', 'ali_sales', 'secret123'),
(2, 'Zain', '0301-4445566', 'zain_sales', 'pass456'),
(3, 'Sara', '0302-7778899', 'sara_sales', 'admin789');

select * from users;
CREATE VIEW sales_team_view AS
SELECT id, name, phone
FROM users;

SELECT * FROM sales_team_view;

create database if not exists view_features_demo ;
use view_features_demo;

create table customers(
customer_id int primary key,
name varchar(50),
city varchar(50)
);

create table orders(
order_id int primary key,
customer_id int, 
amount int
);


INSERT INTO customers VALUES
(1, 'Alice', 'Mumbai'),
(2, 'Bob', 'Delhi'),
(3, 'Charlie', 'Bangalore');

INSERT INTO orders VALUES
(101, 1, 500),
(102, 1, 900),
(103, 2, 300);


create view customer_order_summary as 
select c.customer_id,
c.name,
c.city,
o.order_id,
o.amount
from customers c 
join orders o 
on c.customer_id = o.customer_id;

select name, amount
from customer_order_summary
where amount > 400;


select v.name, sum(v.amount) as total_spent
from customer_order_summary v 
group by v.name;

create database if not exists index_demo;
use index_demo;

create table employees (
emp_id int primary key,
name varchar(50),
department varchar(50),
salary int
);

insert into employees (emp_id, name, department, salary) values 
(1, 'Alice', 'HR', 55000),
(2, 'Bob', 'IT', 72000),
(3, 'Charlie', 'Finance', 48000),
(4, 'David', 'IT', 91000),
(5, 'Eva', 'HR', 65000);

CREATE INDEX idx_emp_name ON employees(name);

CREATE INDEX idx_dept_salary ON employees(department, salary);

SHOW INDEX FROM employees;

DROP INDEX idx_emp_name ON employees;

SHOW INDEX FROM employees;
