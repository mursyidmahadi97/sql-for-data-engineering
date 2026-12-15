WITH order_amounts AS (
    SELECT o.order_id, o.customer_id,
        o.quantity * p.price AS amount
    FROM orders AS o
    JOIN products AS p USING (product_id)
    WHERE o.status <> 'cancelled'
),
customer_totals AS (
    SELECT customer_id, COUNT(*) AS orders,
        SUM(amount) AS total
    FROM order_amounts
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
)
SELECT c.name, c.city, t.orders, t.total
FROM customer_totals AS t
JOIN customers AS c USING (customer_id)
ORDER BY t.total DESC
LIMIT 5;