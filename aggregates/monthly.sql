SELECT date_trunc('month', ordered_at)::date AS month,
    COUNT(*) AS orders,
    SUM(quantity) AS units
FROM orders
WHERE status <> 'cancelled'
GROUP BY month
HAVING COUNT(*) > 400
ORDER BY month;