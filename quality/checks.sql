CREATE OR REPLACE VIEW dq_results AS
SELECT 'clean_orders: unknown customer' AS check_name,
    COUNT(*) AS failures
FROM clean_orders AS o
WHERE NOT EXISTS (SELECT 1 FROM dim_customer AS c
    WHERE c.customer_id = o.customer_id)
UNION ALL
SELECT 'clean_orders: unknown product', COUNT(*)
FROM clean_orders AS o
WHERE NOT EXISTS (SELECT 1 FROM dim_product AS p
    WHERE p.product_id = o.product_id)
UNION ALL
SELECT 'clean_orders: quantity above 10', COUNT(*)
FROM clean_orders WHERE quantity > 10
UNION ALL
SELECT 'fact_sales: rows differ from clean_orders',
    ABS((SELECT COUNT(*) FROM clean_orders)
    - (SELECT COUNT(*) FROM fact_sales))
UNION ALL
SELECT 'dim_customer: overlapping versions', COUNT(*)
FROM dim_customer AS a
JOIN dim_customer AS b ON a.customer_id = b.customer_id
    AND a.customer_key < b.customer_key
    AND a.valid_from < b.valid_to AND b.valid_from < a.valid_to;