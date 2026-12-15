SELECT order_id, quantity * 10 AS points
FROM orders
WHERE quantity * 10 > 40
ORDER BY points DESC, order_id
LIMIT 3;