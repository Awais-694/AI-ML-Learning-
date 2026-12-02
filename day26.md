# Views in SQL and Index in SQL

Two topics today, both about making a database easier and safer to work with. Views change what people see, indexes change how fast the database finds things. The examples use the same customers and orders data as the last two days, plus a new users table and an employees table.

## Views in SQL

A view is a virtual table based on the result-set of an SQL statement. You write a query once, give it a name, and then use that name like a table.

```sql
CREATE VIEW view1 AS
SELECT col1, col2 FROM table_name;
```

A few things that make views useful:

- A view always shows up-to-date data. The database engine recreates the view every time a user queries it, so it never goes stale.
- No data is stored physically (unless it is a materialized view in some databases). The view is only the saved query, not a copy of the rows.
- A view can include columns from one or more tables, so it can sit on top of a join.
- A view can be used in SELECT, JOIN, or even WHERE clauses like a normal table.
- A view helps with security by exposing only certain columns to users. People who query the view never see the columns that were left out of it.

## Example 1: hiding passwords with a view

The users table has a username and a password column, and the sales team should not see those. The view exposes only id, name and phone.

```sql
CREATE VIEW sales_team_view AS
SELECT id, name, phone
FROM users;
```

users:

| id | name | phone        | username   | password  |
|----|------|--------------|------------|-----------|
| 1  | Ali  | 0300-1112233 | ali_sales  | secret123 |
| 2  | Zain | 0301-4445566 | zain_sales | pass456   |
| 3  | Sara | 0302-7778899 | sara_sales | admin789  |

`SELECT * FROM sales_team_view;` — result (verified by running it):

| id | name | phone        |
|----|------|--------------|
| 1  | Ali  | 0300-1112233 |
| 2  | Zain | 0301-4445566 |
| 3  | Sara | 0302-7778899 |

No username, no password — the view simply does not have those columns.

The up-to-date part was checked too: a fourth user (Hassan) was inserted after the view was created, and a fresh `SELECT * FROM sales_team_view` showed him straight away. The view is not a stored copy, so new rows appear in it automatically.

## Example 2: a view over a join

The same customers and orders from the last two days, joined inside a view so the join only has to be written once.

```sql
CREATE VIEW customer_order_summary AS
SELECT c.customer_id,
       c.name,
       c.city,
       o.order_id,
       o.amount
FROM customers c
JOIN orders o
  ON c.customer_id = o.customer_id;
```

Then the view is queried like an ordinary table. Orders above 400:

```sql
SELECT name, amount
FROM customer_order_summary
WHERE amount > 400;
```

Result (verified by running it):

| name  | amount |
|-------|--------|
| Alice | 500    |
| Alice | 900    |

Total spent per customer:

```sql
SELECT v.name, SUM(v.amount) AS total_spent
FROM customer_order_summary v
GROUP BY v.name;
```

Result (verified by running it):

| name  | total_spent |
|-------|-------------|
| Alice | 1400        |
| Bob   | 300         |

Charlie does not appear here at all — the view uses an inner join, and Charlie has no orders, same as in the join examples from the last two days.

## Index in SQL

Indexes are special database objects that make data retrieval faster. Without an index the database scans the whole table to find matching rows; with one it can jump straight to them.

```sql
CREATE INDEX idx_name ON table(col);
CREATE INDEX idx_name ON table(col1, col2);
```

The first one is a single-column index, the second a multi-column index, for queries that filter or sort by both columns together.

```sql
SHOW INDEX FROM table;
DROP INDEX idx_name ON table;
```

`SHOW INDEX` lists the indexes on a table, `DROP INDEX` removes one. A PRIMARY KEY already creates an index by itself, so it shows up in the index list too without ever being created with CREATE INDEX.

## Example: employees

```sql
CREATE INDEX idx_emp_name ON employees(name);
CREATE INDEX idx_dept_salary ON employees(department, salary);
```

employees:

| emp_id | name    | department | salary |
|--------|---------|------------|--------|
| 1      | Alice   | HR         | 55000  |
| 2      | Bob     | IT         | 72000  |
| 3      | Charlie | Finance    | 48000  |
| 4      | David   | IT         | 91000  |
| 5      | Eva     | HR         | 65000  |

The index list was checked locally (MySQL uses `SHOW INDEX FROM employees`; the same check was run with the local equivalent): before the drop it had `idx_emp_name` and `idx_dept_salary`, and after `DROP INDEX idx_emp_name ON employees` only `idx_dept_salary` remained. In MySQL the list would also show the PRIMARY key index in both cases, since `emp_id` is the primary key.

One practical point: an index speeds up reading, but every INSERT or UPDATE has to maintain it as well, so you index the columns you actually search or sort by, not every column.

## The short version

- View — a virtual table built from a query; always up to date because the engine recreates it on every query; stores no data of its own (unless materialized); can sit on a join; used like a normal table in SELECT, JOIN and WHERE; hides columns you do not want to share.
- Index — a special database object that makes data retrieval faster; single-column or multi-column; a PRIMARY KEY makes one automatically; SHOW INDEX lists them, DROP INDEX removes one.

All outputs above were verified by running the queries locally (the MySQL code as sent, adapted only where SQLite differs — `SHOW INDEX` and the `ON table` part of `DROP INDEX` are MySQL syntax). The full code as sent is in day26-views-indexes.sql.
