-- Self Join, Exclusive Joins and Sub-Queries in SQL
-- MySQL. Tables and data are the ones from the lecture.

-- ============================================================
-- SELF JOIN
-- ============================================================
-- A self join is a regular join, but the table is joined with
-- itself. The same table appears twice with two different
-- aliases (a and b), so one copy can play one role and the
-- other copy another role. From the lecture slide:
--
--   SELECT column(s)
--   FROM table AS a
--   JOIN table AS b
--   ON a.col_name = b.col_name;
--
-- Example from the slide: the employees table has id and
-- manager_id. To find each employee's manager, join the table
-- with itself and match the employee's manager_id to the
-- manager's id:
--
--   SELECT a.id AS employee_id, b.id AS manager_id
--   FROM employees AS a
--   JOIN employees AS b
--     ON a.manager_id = b.id;
--
-- (No employees data was shared in the lecture screenshots, so
-- this query is shown as the pattern only and kept commented
-- out so the rest of this file runs as it is.)

-- ============================================================
-- EXCLUSIVE JOINS (practice)
-- ============================================================
CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);

INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Alice', 'Mumbai'),
(2, 'Bob', 'Delhi'),
(3, 'Charlie', 'Bangalore'),
(4, 'David', 'Mumbai');

INSERT INTO orders (order_id, customer_id, amount) VALUES
(101, 1, 500),
(102, 1, 900),
(103, 2, 300),
(104, 5, 700);

-- Left Exclusive Join: customers who never placed an order.
-- A LEFT JOIN keeps every customer; WHERE o.customer_id IS NULL
-- keeps only the rows where no order matched.
SELECT c.*
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;

-- Right Exclusive Join: orders with no matching customer.
-- A RIGHT JOIN keeps every order; WHERE c.customer_id IS NULL
-- keeps only the rows where no customer matched.
SELECT o.*
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;

-- ============================================================
-- SUB-QUERIES
-- ============================================================
-- A sub-query (inner query / nested query) is a query inside
-- another SQL query. It involves two SELECT statements: the
-- inner query runs first and its result is used by the outer
-- query.
CREATE DATABASE IF NOT EXISTS subquery_demo;
USE subquery_demo;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(50),
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    amount INT
);

INSERT INTO customers (customer_id, name, city) VALUES
(1, 'Alice', 'Mumbai'),
(2, 'Bob', 'Delhi'),
(3, 'Charlie', 'Bangalore'),
(4, 'David', 'Mumbai');

INSERT INTO orders (order_id, customer_id, amount) VALUES
(101, 1, 500),
(102, 1, 900),
(103, 2, 300),
(104, 5, 700);

-- 1. Orders above the average order amount.
-- The inner query finds the average (600); the outer query
-- keeps only orders above it.
SELECT order_id, customer_id, amount
FROM orders
WHERE amount > (
    SELECT AVG(amount)
    FROM orders
);

-- 2. Number of orders for each customer.
-- A correlated sub-query: it runs once per customer row, using
-- that row's customer_id, and returns the count as a column.
SELECT c.name,
       (
           SELECT COUNT(*)
           FROM orders o
           WHERE o.customer_id = c.customer_id
       ) AS order_count
FROM customers c;

-- 3. Average order amount per customer.
-- The sub-query in the FROM clause builds a small summary
-- table first (one row per customer), and the outer query
-- simply reads from it.
SELECT summary.customer_id,
       summary.avg_amount
FROM (
    SELECT customer_id,
           AVG(amount) AS avg_amount
    FROM orders
    GROUP BY customer_id
) AS summary;
