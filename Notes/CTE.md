# Common Table Expressions (CTEs)

A Common Table Expression (CTE) is a temporary result set that you can reference within another `SELECT`, `INSERT`, `UPDATE`, or `DELETE` statement.

## Benefits of CTEs
- **Readability**: Breaks complex queries into simpler, logical blocks.
- **Recursion**: Enables hierarchical query structures (e.g., organizational charts).

## Standard CTE Syntax

```sql
WITH DeptAverage AS (
    SELECT department_id, AVG(salary) AS avg_salary
    FROM employees
    GROUP BY department_id
)
SELECT e.employee_name, e.salary, d.avg_salary
FROM employees e
JOIN DeptAverage d ON e.department_id = d.department_id
WHERE e.salary > d.avg_salary;
```

## Recursive CTE Syntax (PostgreSQL / MySQL 8.0+)

```sql
WITH RECURSIVE OrgChart AS (
    -- Anchor member
    SELECT employee_id, manager_id, employee_name, 1 AS level
    FROM employees
    WHERE manager_id IS NULL
    
    UNION ALL
    
    -- Recursive member
    SELECT e.employee_id, e.manager_id, e.employee_name, o.level + 1
    FROM employees e
    INNER JOIN OrgChart o ON e.manager_id = o.employee_id
)
SELECT * FROM OrgChart;
```
