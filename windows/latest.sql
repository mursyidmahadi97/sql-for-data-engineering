WITH ranked AS (
    SELECT customer_id, order_id, ordered_at,
        ROW_NUMBER() OVER (
            PARTITION BY customer_id
            ORDER BY ordered_at DESC
        ) AS rn
    FROM orders
    WHERE customer_id IS NOT NULL
)
SELECT customer_id, order_id, ordered_at
FROM ranked
WHERE rn = 1
ORDER BY customer_id
LIMIT 5;