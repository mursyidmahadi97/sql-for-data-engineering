SELECT COUNT(*) AS rows, COUNT(DISTINCT order_id) AS orders
FROM 'data/orders_*.csv';

DESCRIBE SELECT * FROM 'data/orders_*.csv';

COPY (
    SELECT DISTINCT * REPLACE (quantity::INTEGER AS quantity)
    FROM read_csv('data/orders_*.csv', types = {'quantity': 'VARCHAR'})
    WHERE regexp_full_match(quantity, '[0-9]+')
) TO 'data/orders.parquet' (FORMAT parquet);

WITH latest AS (
    SELECT * FROM 'data/orders.parquet'
    QUALIFY ROW_NUMBER() OVER (
        PARTITION BY order_id ORDER BY updated_at DESC) = 1
)
SELECT status, COUNT(*) AS orders,
    ROUND(SUM(quantity * unit_price), 2) AS revenue
FROM latest GROUP BY status ORDER BY status;