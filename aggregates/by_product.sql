SELECT product_id,
    COUNT(*) AS orders,
    SUM(quantity) AS units,
    COUNT(*) FILTER (WHERE status = 'cancelled') AS cancelled
FROM orders
GROUP BY product_id
ORDER BY units DESC;