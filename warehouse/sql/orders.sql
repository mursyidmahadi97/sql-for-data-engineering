INSERT INTO core.load_log(load_day, staged, rejected)
SELECT current_setting('etl.day')::date, COUNT(*),
    COUNT(*) FILTER (WHERE NOT pg_input_is_valid(quantity, 'integer'))
FROM staging.orders
ON CONFLICT (load_day) DO UPDATE SET
    staged = EXCLUDED.staged,
    rejected = EXCLUDED.rejected,
    loaded_at = now();

WITH ranked AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY order_id ORDER BY updated_at DESC) AS rn
    FROM staging.orders
    WHERE pg_input_is_valid(quantity, 'integer')
)
MERGE INTO core.orders AS t
USING (SELECT * FROM ranked WHERE rn = 1) AS s
ON t.order_id = s.order_id::int
WHEN MATCHED AND t.updated_at < s.updated_at::timestamptz THEN
    UPDATE SET status = s.status,
        quantity = s.quantity::int,
        updated_at = s.updated_at::timestamptz
WHEN NOT MATCHED THEN INSERT VALUES (
    s.order_id::int, s.customer_id::int, s.product_id, s.quantity::int,
    s.unit_price::numeric, s.status,
    s.ordered_at::timestamptz, s.updated_at::timestamptz);

TRUNCATE staging.orders;