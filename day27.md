# Stored Procedures in SQL

A stored procedure is a predefined set of SQL statements that you can save in the database and execute whenever needed. Instead of writing the same query again and again, you write it once, give it a name, and call it by that name.

## The example: accounts

The same three people as the transactions day — Adam, Bob and Charlie — this time with their balances in an accounts table.

accounts:

| account_id | holder_name | balance |
|------------|-------------|---------|
| 1          | Adam        | 500.00  |
| 2          | Bob         | 300.00  |
| 3          | Charlie     | 1000.00 |

## Creating a procedure

```sql
CREATE PROCEDURE procedure_name (parameters)
BEGIN
  -- SQL statements
END;
```

Two things to notice. First, the parameters sit in the brackets after the name — a procedure can take parameters, or none at all. Second, the body sits between BEGIN and END, and it can hold more than one statement.

### Why DELIMITER matters

MySQL normally ends a statement at the first `;`. A procedure body has `;` inside it, so MySQL would stop in the middle of the CREATE PROCEDURE. The fix is to change the delimiter first:

```sql
DELIMITER $$

CREATE PROCEDURE ...
BEGIN
    ...
END $$

DELIMITER ;
```

While the delimiter is `$$`, MySQL reads the whole CREATE PROCEDURE as one statement and only ends it at `$$`. After that, `DELIMITER ;` switches it back to normal.

## Procedure 1: check_balance — with a parameter

```sql
CREATE PROCEDURE check_balance(IN acc_id INT)
BEGIN
    SELECT holder_name, balance
    FROM accounts
    WHERE account_id = acc_id;
END $$
```

`IN acc_id INT` means a value is passed in when the procedure is called, and the procedure uses that value in its query.

```sql
CALL check_balance(1);
```

Result (verified by running the query inside it):

| holder_name | balance |
|-------------|---------|
| Adam        | 500.00  |

## Procedure 2: check_all_balances — no parameters

```sql
CREATE PROCEDURE check_all_balances()
BEGIN
    SELECT account_id, holder_name, balance
    FROM accounts;
END $$
```

```sql
CALL check_all_balances();
```

Result (verified by running the query inside it):

| account_id | holder_name | balance |
|------------|-------------|---------|
| 1          | Adam        | 500.00  |
| 2          | Bob         | 300.00  |
| 3          | Charlie     | 1000.00 |

## Calling a procedure

A procedure does nothing until it is called. `CALL procedure_name(...)` runs it, with the values for its parameters in the brackets — or empty brackets when it takes none.

## Where this fits: Data Collection

The second screenshot from today is the Data Collection slide: one of the popular techniques is Databases — SQLAlchemy, sqlite3, PyMySQL, pymongo, py2neo. SQL is the language you use to pull data out of those databases, and stored procedures are one of the tools inside it: a query saved in the database itself, called whenever you need that data.

## The short version

- Stored procedure — a predefined set of SQL statements saved in the database, executed whenever needed by calling its name.
- Parameters — values passed in when calling, like `IN acc_id INT`; a procedure can also take none.
- DELIMITER — change it while creating a procedure so the `;` inside the body does not end the statement early; change it back afterwards.
- CALL — runs the procedure, with the parameter values in the brackets.

One honest note on verification: MySQL is not installed here, so the procedures themselves could not be executed locally — SQLite has no CREATE PROCEDURE. The queries inside both procedures were run and their outputs verified, and the procedure code is the MySQL code as sent. The full code as sent is in day27-stored-procedures.sql.
