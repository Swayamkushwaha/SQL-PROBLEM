# SQL Syntax Cheat Sheet

Quick-reference for SQL functions, syntax patterns, and command styles.

## Common Operations

### String Functions
- `CONCAT(str1, str2)`: Joins strings.
- `SUBSTRING(str, pos, len)`: Extracts substring.
- `TRIM(str)`: Removes leading/trailing spaces.
- `UPPER(str)` / `LOWER(str)`: Converts case.

### Numeric Functions
- `ROUND(num, decimals)`: Rounds to specified decimals.
- `COALESCE(val1, val2, ...)`: Returns the first non-null value.

### Date Functions
- `CURRENT_DATE`: Returns today's date.
- `DATEDIFF(date1, date2)`: Returns difference in days.
- `DATE_ADD(date, INTERVAL expr unit)`: Adds time to date.

## Conditional Logic (CASE WHEN)

```sql
SELECT employee_name,
       CASE 
           WHEN salary > 100000 THEN 'High Pay'
           WHEN salary > 50000 THEN 'Medium Pay'
           ELSE 'Low Pay'
       END AS pay_grade
FROM employees;
```
