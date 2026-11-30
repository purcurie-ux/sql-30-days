# Data Dictionary

| Metric | Formula | Grain | Filters |
| --- | --- | --- | --- |
| Order line revenue | unit_price * quantity * (1 - discount) | One order line | None |
| Revenue per product | Sum of order line revenue per product_id | One row per product | None |
| Revenue per order | Sum of order line revenue per order_id | One row per order | None |
| Orders per customer | Count of rows in orders per customer_id | One row per customer | None |
| Orders per ship country | Count of rows in orders per ship_country | One row per country | None |
| Orders per month | Count of rows in orders per year and month of order_date | One row per month | None |
| Average freight per country | Average of freight per ship_country | One row per country | None |
