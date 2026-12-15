SELECT 'orders with unknown customer' AS check_name, COUNT(*) AS failures
FROM core.orders AS o
WHERE NOT EXISTS (SELECT 1 FROM core.customers AS c
                WHERE c.customer_id = o.customer_id)
UNION ALL
SELECT 'quantity above 10', COUNT(*)
FROM core.orders WHERE quantity > 10
UNION ALL
SELECT 'too many rejected rows', COUNT(*)
FROM core.load_log WHERE rejected > 5
UNION ALL
SELECT 'mart revenue differs from core', COUNT(*)
FROM (SELECT SUM(revenue) AS total FROM mart.daily_sales) AS m,
    (SELECT SUM(quantity * unit_price) AS total FROM core.orders) AS c
WHERE m.total IS DISTINCT FROM c.total;