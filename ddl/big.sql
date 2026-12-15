DROP TABLE IF EXISTS big_orders;
CREATE TABLE big_orders AS
SELECT i AS order_id,
    1 + i % 50000 AS customer_id,
    TIMESTAMPTZ '2026-01-01' + (i % 270) * INTERVAL '1 day' AS ordered_at,
    1 + i % 5 AS quantity
FROM generate_series(1, 1000000) AS i;
ANALYZE big_orders;