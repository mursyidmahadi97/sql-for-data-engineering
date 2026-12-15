SELECT order_id, status, quantity
FROM orders
WHERE status = 'shipped'
    AND quantity >= 4
ORDER BY order_id
LIMIT 5;