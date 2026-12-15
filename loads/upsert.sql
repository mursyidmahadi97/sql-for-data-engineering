\set ON_ERROR_STOP on
BEGIN;

SELECT order_id, quantity AS bad_quantity
FROM stg_orders
WHERE NOT pg_input_is_valid(quantity, 'integer');

WITH ranked AS (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY order_id ORDER BY updated_at DESC
    ) AS rn
    FROM stg_orders
    WHERE pg_input_is_valid(quantity, 'integer')
)
INSERT INTO clean_orders
SELECT order_id::int, customer_id::int, product_id,
    quantity::int, unit_price::numeric, status,
    ordered_at::timestamptz, updated_at::timestamptz
FROM ranked
WHERE rn = 1
ON CONFLICT (order_id) DO UPDATE SET
    status = EXCLUDED.status,
    quantity = EXCLUDED.quantity,
    updated_at = EXCLUDED.updated_at;

TRUNCATE stg_orders;
SELECT COUNT(*) AS clean_rows FROM clean_orders;
COMMIT;