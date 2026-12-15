WITH daily AS (
    SELECT ordered_at::date AS day, COUNT(*) AS orders
    FROM orders
    WHERE ordered_at < '2026-01-08'
    GROUP BY day
)
SELECT day, orders,
    LAG(orders) OVER (ORDER BY day) AS prev_day,
    orders - LAG(orders) OVER (ORDER BY day) AS change,
    SUM(orders) OVER (ORDER BY day) AS running_total,
    ROUND(AVG(orders) OVER (ORDER BY day
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW), 1) AS avg_3d
FROM daily
ORDER BY day;