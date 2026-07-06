# Indexes

Indexes are used to retrieve data from the database more quickly than otherwise. Users cannot see the indexes; they are just used to speed up searches/queries.

## Types of Indexes

- **Clustered Index**: Determines the physical order of data in a table. A table can have only one clustered index (usually the Primary Key).
- **Non-Clustered Index**: Contains pointers to the physical rows. A table can have multiple non-clustered indexes.
- **Unique Index**: Ensures that no two rows have duplicate values in the index columns.

## Creating Indexes

```sql
-- Create a standard index on a single column
CREATE INDEX idx_employee_lastname ON employees (last_name);

-- Create a composite index on multiple columns
CREATE INDEX idx_order_customer_date ON orders (customer_id, order_date);
```

## Index Maintenance and Considerations
- **Drawback**: Indexes slow down write operations (`INSERT`, `UPDATE`, `DELETE`) because the index itself must be updated.
- **Best Practice**: Only index columns that are frequently used in `WHERE`, `JOIN`, or `ORDER BY` clauses.
