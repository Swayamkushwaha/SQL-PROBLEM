# SQL Joins

Joins are used to combine rows from two or more tables based on a related column between them.

## Types of Joins

- **INNER JOIN**: Returns records that have matching values in both tables.
- **LEFT (OUTER) JOIN**: Returns all records from the left table, and the matched records from the right table. If no match, NULL is returned for right table.
- **RIGHT (OUTER) JOIN**: Returns all records from the right table, and the matched records from the left table.
- **FULL (OUTER) JOIN**: Returns all records when there is a match in either left or right table.
- **CROSS JOIN**: Returns the Cartesian product of the two tables (every row of the first table paired with every row of the second table).
- **SELF JOIN**: A regular join, but the table is joined with itself.

## Visualizing Joins

```sql
-- Inner Join Example
SELECT users.id, profiles.bio
FROM users
INNER JOIN profiles ON users.id = profiles.user_id;

-- Left Join Example
SELECT users.id, orders.order_date
FROM users
LEFT JOIN orders ON users.id = orders.user_id;
```
