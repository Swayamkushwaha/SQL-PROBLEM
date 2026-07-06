# SQL Basics

A fundamental guide to understanding SQL structure, execution order, and basic querying.

## Standard SQL Query Structure

```sql
SELECT column1, column2, AGGREGATE_FUNCTION(column3)
FROM table_name
WHERE condition
GROUP BY column1, column2
HAVING aggregate_condition
ORDER BY column1 ASC, column2 DESC
LIMIT number;
```

## SQL Query Execution Order

When a query is executed, the database engine processes clauses in the following order:

1. **`FROM` / `JOIN`**: The database gets the base tables and joins them.
2. **`WHERE`**: Filters the rows based on the condition.
3. **`GROUP BY`**: Groups rows sharing a common attribute.
4. **`HAVING`**: Filters groups based on aggregate conditions (cannot use `WHERE` for this).
5. **`SELECT`**: Determines which columns to return.
6. **`DISTINCT`**: Removes duplicate rows.
7. **`ORDER BY`**: Sorts the final result set.
8. **`LIMIT` / `OFFSET`**: Restricts the number of output rows.
