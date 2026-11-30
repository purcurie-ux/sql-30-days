# SQL Style Guide

Rules I follow in every query in this repo.

1. **Keywords in uppercase:** `SELECT`, `FROM`, `WHERE`, `ORDER BY`, `CASE`.
2. **Names in `snake_case`:** `company_name_clean`, not `CompanyNameClean`.
3. **One column per line** when a query has more than two columns.
4. **No `SELECT *`** in finished queries. Name the columns you need.
5. **Always use `AS`** for aliases, with clear names (`stock_value`, not `sv`).
6. **End every query with `;`.**
7. **Start each query with a comment:** what it answers, in one line.
8. **Check every result:** row count first, then a few rows by eye.
9. **Handle NULLs on purpose:** use `IS NULL` and `COALESCE`, never `= NULL`.
10. **Check edge values** (exactly 10, exactly 30, zero) when using `<` and `<=`.

## Example

```sql
-- Label each product by price tier
SELECT
    product_name,
    unit_price,
    CASE
        WHEN unit_price < 10 THEN 'Cheap'
        WHEN unit_price <= 30 THEN 'Mid'
        ELSE 'Premium'
    END AS tier
FROM products
ORDER BY unit_price;
```
