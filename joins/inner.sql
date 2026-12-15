SELECT o.order_id, c.name, c.city, p.name AS product,
    o.quantity * p.price AS amount
FROM orders AS o
JOIN customers AS c ON c.customer_id = o.customer_id
JOIN products AS p ON p.product_id = o.product_id
ORDER BY o.order_id
LIMIT 5;