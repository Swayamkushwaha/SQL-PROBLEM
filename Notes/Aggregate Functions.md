# Aggregate Functions

Aggregate functions perform a calculation on a set of values and return a single value.

## Common Aggregate Functions

- **`COUNT()`**: Returns the number of rows.
- **`SUM()`**: Returns the total sum of a numeric column.
- **`AVG()`**: Returns the average value of a numeric column.
- **`MIN()`**: Returns the minimum value.
- **`MAX()`**: Returns the maximum value.

## GROUP BY and HAVING

Aggregates are typically used in conjunction with the `GROUP BY` clause. To filter on aggregate results, you must use `HAVING` instead of `WHERE`.

```sql
SELECT department_id, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > 50000;
```
