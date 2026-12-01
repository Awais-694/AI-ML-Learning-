# Self Join, Exclusive Joins and Sub-Queries in SQL

This follows on from the joins in the previous day. Same idea — customers and their orders, linked by `customer_id` — but this time with the data from the lecture, and three new things: joining a table with itself, keeping only the rows that do not match, and putting a query inside another query.

## The tables

customers:

| customer_id | name    | city      |
|-------------|---------|-----------|
| 1           | Alice   | Mumbai    |
| 2           | Bob     | Delhi     |
| 3           | Charlie | Bangalore |
| 4           | David   | Mumbai    |

orders:

| order_id | customer_id | amount |
|----------|-------------|--------|
| 101      | 1           | 500    |
| 102      | 1           | 900    |
| 103      | 2           | 300    |
| 104      | 5           | 700    |

Same two mismatches as before, which is what makes the exclusive joins work: Charlie (3) and David (4) have no orders, and order 104 belongs to customer 5, who does not exist in the customers table.

## Self Join

A self join is a regular join, but the table is joined with itself. You write the table twice with two different aliases, so one copy plays one role and the other copy plays another role.

```sql
SELECT column(s)
FROM table as a
JOIN table as b
ON a.col_name = b.col_name;
```

The example from the lecture is an employees table with `id` and `manager_id`. Every employee's manager is also an employee, so the manager's row lives in the same table. Joining the table with itself and matching `a.manager_id = b.id` pairs each employee with their manager:

```sql
SELECT a.id AS employee_id, b.id AS manager_id
FROM employees AS a
JOIN employees AS b
  ON a.manager_id = b.id;
```

No employees data was shared in the lecture screenshots — only the table structure and the syntax — so there is no output to show for this one. The pattern is the point: two aliases, one table, rows matched against other rows of the same table. The query itself was checked and it runs as written.

## Left Exclusive Join

A LEFT JOIN keeps every customer, matched or not. Adding `WHERE o.customer_id IS NULL` throws away the matched rows and keeps only the customers who never placed an order — the part of the left circle that does not overlap.

```sql
SELECT c.*
FROM customers AS c
LEFT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE o.customer_id IS NULL;
```

Result (verified by running it):

| customer_id | name    | city      |
|-------------|---------|-----------|
| 3           | Charlie | Bangalore |
| 4           | David   | Mumbai    |

Charlie and David are the only two customers with no orders.

## Right Exclusive Join

The mirror image: a RIGHT JOIN keeps every order, and `WHERE c.customer_id IS NULL` keeps only the orders with no matching customer — the part of the right circle that does not overlap.

```sql
SELECT o.*
FROM customers AS c
RIGHT JOIN orders AS o
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL;
```

Result (verified by running it):

| order_id | customer_id | amount |
|----------|-------------|--------|
| 104      | 5           | 700    |

Order 104 is the only order whose customer (5) does not exist.

## Sub-Queries

A sub-query, also called an inner query or a nested query, is a query within another SQL query. It involves two SELECT statements: the inner query runs first, and the outer query uses its result.

```sql
SELECT column(s)
FROM table_name
WHERE col_name operator
( subquery );
```

### 1. Orders above the average amount

The inner query works out the average order amount, and the outer query keeps only the orders above it.

```sql
SELECT order_id, customer_id, amount
FROM orders
WHERE amount > (
    SELECT AVG(amount)
    FROM orders
);
```

The average of 500, 900, 300 and 700 is 600. Result (verified by running it):

| order_id | customer_id | amount |
|----------|-------------|--------|
| 102      | 1           | 900    |
| 104      | 5           | 700    |

### 2. Number of orders for each customer

This one is a correlated sub-query: it runs once per customer row, using that row's `customer_id`, and returns the count as a column. Customers with no orders get 0, not a missing row.

```sql
SELECT c.name,
       (
           SELECT COUNT(*)
           FROM orders o
           WHERE o.customer_id = c.customer_id
       ) AS order_count
FROM customers c;
```

Result (verified by running it):

| name    | order_count |
|---------|-------------|
| Alice   | 2           |
| Bob     | 1           |
| Charlie | 0           |
| David   | 0           |

### 3. Average order amount per customer

Here the sub-query sits in the FROM clause. It builds a small summary table first — one row per customer, with that customer's average amount — and the outer query simply reads from it.

```sql
SELECT summary.customer_id,
       summary.avg_amount
FROM (
    SELECT customer_id,
           AVG(amount) AS avg_amount
    FROM orders
    GROUP BY customer_id
) AS summary;
```

Result (verified by running it):

| customer_id | avg_amount |
|-------------|------------|
| 1           | 700.0      |
| 2           | 300.0      |
| 5           | 700.0      |

Note that customer 5 appears here even though no such customer exists in the customers table — the summary is built from the orders table alone, so it includes every customer_id found in orders.

## The short version

- Self Join — one table joined with itself using two aliases; used when rows relate to other rows of the same table (an employee and their manager).
- Left Exclusive Join — LEFT JOIN plus `WHERE right_table.key IS NULL`: only the left-side rows with no match.
- Right Exclusive Join — RIGHT JOIN plus `WHERE left_table.key IS NULL`: only the right-side rows with no match.
- Sub-query — a query inside another query; the inner query runs first and the outer query uses its result. It can sit in the WHERE clause, in the SELECT list (correlated, runs per row), or in the FROM clause as a summary table.

One small fix while writing this up: in the CREATE TABLE for customers that was sent, a line of message text had slipped into the code after `name varchar(50),`. It was removed so the file runs; everything else is the code as sent. All outputs above were verified by running the queries locally.
