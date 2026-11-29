# Transactions (SQL)

A transaction is a series of operations that is seen as a whole — either all of them succeed, or none of them do.

## ACID Properties

- Atomicity — All statements succeed or none succeed.
- Consistency — Data moves from one valid state to another.
- Isolation — Parallel transactions don't interfere.
- Durability — Committed data is permanently saved.

## Autocommit

By default MySQL runs in autocommit mode: every statement is its own transaction and is saved right away.

Disable autocommit:

```sql
SET autocommit = 0;
```

Enable autocommit:

```sql
SET autocommit = 1;
```

## Start and Commit

```sql
START TRANSACTION;

UPDATE accounts SET balance = balance - 50 WHERE id = 1;
UPDATE accounts SET balance = balance + 50 WHERE id = 2;

COMMIT;
```

Both updates are one unit now. If anything fails before COMMIT, nothing is saved. After COMMIT, the transfer is permanent.

Starting data:

| id | name    | balance |
|----|---------|---------|
| 1  | Adam    | 500.00  |
| 2  | Bob     | 300.00  |
| 3  | Charlie | 1000.00 |

After the transaction (verified by running it):

| id | name    | balance |
|----|---------|---------|
| 1  | Adam    | 450.00  |
| 2  | Bob     | 350.00  |
| 3  | Charlie | 1000.00 |

## Savepoint

A savepoint marks a point inside a transaction you can roll back to, without undoing the whole transaction.

```sql
START TRANSACTION;

UPDATE accounts SET balance = balance + 100 WHERE id = 1;
SAVEPOINT after_wallet_topup;

UPDATE accounts SET balance = balance + 10 WHERE id = 1;

ROLLBACK TO after_wallet_topup;
COMMIT;
```

What happened, step by step (verified by running it):

- Adam starts at 450.00 (after the first transaction).
- +100 takes him to 550.00, and the savepoint is set here.
- +10 takes him to 560.00.
- ROLLBACK TO after_wallet_topup undoes only the +10, back to 550.00.
- COMMIT saves 550.00.

Final balances: Adam 550.00, Bob 350.00, Charlie 1000.00.

The point of a savepoint: a mistake in one step does not force you to throw away the good work before it.
