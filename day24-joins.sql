-- JOINs in SQL — MySQL (from lecture screenshots, 2026-11-30)
-- Cleaned runnable version of the pasted code:
-- the pasted text repeated the CREATE TABLE customers + inserts,
-- which would fail with "table already exists" on a second run.

use prime;

CREATE TABLE customers(
  customer_id int PRIMARY KEY,
  name VARCHAR(50),
  city varchar(50)
);

INSERT INTO customers VALUES
(1, 'Awais', 'Mangla'),
(2, 'Saboor', 'Mirpur'),
(3, 'Zain', 'Islamabad'),
(4, 'Kamran', 'Mangla');

create table orders (
order_id int primary key,
customer_id int,
amount int
);

insert into orders values
(101, 1, 500),
(102, 1, 900),
(103, 2, 300),
(104, 5, 700);

select * from customers;
select * from orders;

-- INNER JOIN: only matching rows (3 rows)
select *
from customers c
inner join orders o
on c.customer_id = o.customer_id;

select c.customer_id, o.order_id, c.name
from customers c
inner join orders o
on c.customer_id = o.customer_id;

-- LEFT JOIN: all customers, NULLs for Zain and Kamran (5 rows)
select *
from customers c
left join orders o
on c.customer_id = o.customer_id;

-- RIGHT JOIN: all orders, NULLs for order 104 (4 rows)
select *
from customers c
right join orders o
on c.customer_id = o.customer_id;

-- FULL OUTER JOIN via UNION: everything from both sides (6 rows)
select *
from customers c
left join orders o
on c.customer_id = o.customer_id
union
select *
from customers c
right join orders o
on c.customer_id = o.customer_id;
