# Views

A View is a virtual table based on the result-set of an SQL statement. It contains rows and columns just like a real table.

## Creating a View

```sql
CREATE VIEW ActiveCustomers AS
SELECT customer_id, first_name, last_name, email
FROM customers
WHERE status = 'Active';
```

## Querying a View

```sql
SELECT * FROM ActiveCustomers WHERE last_name LIKE 'S%';
```

## Why Use Views?
1. **Security**: Restrict user access to specific columns/rows rather than whole tables.
2. **Simplicity**: Hide complex joins and calculations from frontend queries.
3. **Consistency**: Ensure standard queries are written in one place.
