# Window Functions

Window functions perform calculations across a set of table rows that are somehow related to the current row. Unlike aggregate functions, they do not cause rows to be grouped into a single output row.

## Syntax

```sql
FUNCTION_NAME() OVER (
    [PARTITION BY partition_column]
    [ORDER BY sort_column]
    [ROWS/RANGE frame_specification]
)
```

## Essential Window Functions

### 1. Ranking Functions
- **`ROW_NUMBER()`**: Assigns a unique sequential integer to rows starting at 1.
- **`RANK()`**: Assigns a rank with gaps when values are equal.
- **`DENSE_RANK()`**: Assigns a rank without gaps.

### 2. Value Functions
- **`LAG(col, offset)`**: Accesses data from a previous row.
- **`LEAD(col, offset)`**: Accesses data from a subsequent row.
- **`FIRST_VALUE(col)`**: Returns the first value in the window frame.
- **`LAST_VALUE(col)`**: Returns the last value in the window frame.

## Example

```sql
SELECT 
    employee_name, 
    department_id, 
    salary,
    DENSE_RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) as salary_rank
FROM employees;
```
