\set ON_ERROR_STOP on
BEGIN;

CREATE TEMP TABLE batch ON COMMIT DROP AS
WITH ranked AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY order_id ORDER BY updated_at DESC
    ) AS rn
    FROM stg_orders
    WHERE pg_input_is_valid(quantity, 'integer')
        AND updated_at::timestamptz > (
            SELECT watermark FROM etl_state WHERE pipeline = 'orders')
)
SELECT order_id::int, customer_id::int, product_id,
    quantity::int, unit_price::numeric, status,
    ordered_at::timestamptz, updated_at::timestamptz
FROM ranked WHERE rn = 1;

SELECT COUNT(*) AS new_or_changed FROM batch;

MERGE INTO clean_orders AS t
USING batch AS s
ON t.order_id = s.order_id
WHEN MATCHED THEN UPDATE SET
    status = s.status, quantity = s.quantity,
    updated_at = s.updated_at
WHEN NOT MATCHED THEN INSERT VALUES (
    s.order_id, s.customer_id, s.product_id, s.quantity,
    s.unit_price, s.status, s.ordered_at, s.updated_at);

UPDATE etl_state
SET watermark = COALESCE(
    (SELECT MAX(updated_at) FROM batch), watermark)
WHERE pipeline = 'orders';

TRUNCATE stg_orders;
SELECT * FROM etl_state;
COMMIT;