SELECT COUNT(*) AS orders,
    COUNT(customer_id) AS with_customer,
    COUNT(DISTINCT customer_id) AS customers,
    SUM(quantity) AS units,
    ROUND(AVG(quantity), 2) AS avg_qty,
    MIN(ordered_at)::date AS first_day,
    MAX(ordered_at)::date AS last_day
FROM orders;