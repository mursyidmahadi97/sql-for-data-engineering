--    SELECT p.product_id, p.name,
--        COUNT(o.order_id) AS orders,
--        COALESCE(SUM(o.quantity), 0) AS units
--    FROM products AS p
--    LEFT JOIN orders AS o ON o.product_id = p.product_id
--    GROUP BY p.product_id, p.name
--    ORDER BY p.product_id;

SELECT o.product_id, o.quantity, o.status, c.name, c.city
FROM orders as o
LEFT JOIN customers AS c ON c.customer_id = o.customer_id
WHERE quantity = 1