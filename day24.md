# JOINs in SQL

A JOIN combines rows from two tables using a related column — here, `customer_id` links customers to their orders.

## The tables

customers:

| customer_id | name   | city      |
|-------------|--------|-----------|
| 1           | Awais  | Mangla    |
| 2           | Saboor | Mirpur    |
| 3           | Zain   | Islamabad |
| 4           | Kamran | Mangla    |

orders:

| order_id | customer_id | amount |
|----------|-------------|--------|
| 101      | 1           | 500    |
| 102      | 1           | 900    |
| 103      | 2           | 300    |
| 104      | 5           | 700    |

Notice two mismatches that make the joins interesting: Zain (3) and Kamran (4) have no orders, and order 104 belongs to customer 5, who does not exist in the customers table.

## INNER JOIN

Only the rows that match in both tables.

```sql
SELECT column(s)
FROM tableA
INNER JOIN tableB
ON tableA.col_name = tableB.col_name;
```

```sql
SELECT *
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;
```

Result (verified by running it):

| customer_id | name   | city   | order_id | customer_id | amount |
|-------------|--------|--------|----------|-------------|--------|
| 1           | Awais  | Mangla | 101      | 1           | 500    |
| 1           | Awais  | Mangla | 102      | 1           | 900    |
| 2           | Saboor | Mirpur | 103      | 2           | 300    |

Zain, Kamran and order 104 are all missing — they have no match on the other side. Picking only the columns you need gives a cleaner result:

```sql
SELECT c.customer_id, o.order_id, c.name
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;
```

| customer_id | order_id | name   |
|-------------|----------|--------|
| 1           | 101      | Awais  |
| 1           | 102      | Awais  |
| 2           | 103      | Saboor |

## LEFT JOIN

All rows from the left table (customers), plus matching rows from the right table. Customers without orders still appear, with NULLs where the order would be.

```sql
SELECT *
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;
```

Result (verified by running it):

| customer_id | name   | city      | order_id | customer_id | amount |
|-------------|--------|-----------|----------|-------------|--------|
| 1           | Awais  | Mangla    | 101      | 1           | 500    |
| 1           | Awais  | Mangla    | 102      | 1           | 900    |
| 2           | Saboor | Mirpur    | 103      | 2           | 300    |
| 3           | Zain   | Islamabad | NULL     | NULL        | NULL   |
| 4           | Kamran | Mangla    | NULL     | NULL        | NULL   |

## RIGHT JOIN

The mirror image: all rows from the right table (orders), plus matching customers. Orders without a customer still appear, with NULLs on the customer side.

```sql
SELECT *
FROM customers c
RIGHT JOIN orders o
ON c.customer_id = o.customer_id;
```

Result (verified by running it):

| customer_id | name   | city   | order_id | customer_id | amount |
|-------------|--------|--------|----------|-------------|--------|
| 1           | Awais  | Mangla | 101      | 1           | 500    |
| 1           | Awais  | Mangla | 102      | 1           | 900    |
| 2           | Saboor | Mirpur | 103      | 2           | 300    |
| NULL        | NULL   | NULL   | 104      | 5           | 700    |

## FULL OUTER JOIN

Everything from both sides — matched rows plus the unmatched rows from each table. MySQL has no FULL OUTER JOIN keyword, so it is written as a LEFT JOIN combined with a RIGHT JOIN using UNION.

```sql
SELECT * FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
UNION
SELECT * FROM customers AS c
RIGHT JOIN orders AS o
ON c.customer_id = o.customer_id;
```

Result (verified by running it — 6 rows):

| customer_id | name   | city      | order_id | customer_id | amount |
|-------------|--------|-----------|----------|-------------|--------|
| 1           | Awais  | Mangla    | 101      | 1           | 500    |
| 1           | Awais  | Mangla    | 102      | 1           | 900    |
| 2           | Saboor | Mirpur    | 103      | 2           | 300    |
| 3           | Zain   | Islamabad | NULL     | NULL        | NULL   |
| 4           | Kamran | Mangla    | NULL     | NULL        | NULL   |
| NULL        | NULL   | NULL      | 104      | 5           | 700    |

UNION removes duplicate rows, so the three matched rows appear only once. (UNION may also reorder the rows — the order above is grouped for reading.)

## The short version

- INNER JOIN — only matches.
- LEFT JOIN — everything on the left, NULLs where the right side has no match.
- RIGHT JOIN — everything on the right, NULLs where the left side has no match.
- FULL OUTER JOIN — everything on both sides (in MySQL: LEFT JOIN UNION RIGHT JOIN).
