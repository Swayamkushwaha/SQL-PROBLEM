# Transactions

A transaction is a single unit of work that contains one or more SQL statements. A transaction is completed only if all statements within it succeed.

## ACID Properties

- **Atomicity**: All changes are made, or none are (all-or-nothing).
- **Consistency**: A transaction transforms a database from one valid state to another.
- **Isolation**: Concurrent transactions do not interfere with each other.
- **Durability**: Once committed, changes survive database crashes.

## Transaction Control Statements

- **`BEGIN TRANSACTION` / `START TRANSACTION`**: Marks the beginning.
- **`COMMIT`**: Saves all changes made during the transaction.
- **`ROLLBACK`**: Reverts all changes since the start.
- **`SAVEPOINT`**: Establishes a point to rollback to without reverting the whole transaction.

## Example

```sql
START TRANSACTION;

UPDATE accounts SET balance = balance - 100 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 100 WHERE account_id = 2;

-- If both updates succeed:
COMMIT;

-- If an error occurs:
-- ROLLBACK;
```
