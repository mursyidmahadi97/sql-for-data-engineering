SELECT dt.date_key, dt.day_name,
    COUNT(*) AS orders, SUM(f.amount) AS revenue
FROM fact_sales AS f
JOIN dim_date AS dt USING (date_key)
GROUP BY dt.date_key, dt.day_name
ORDER BY dt.date_key;

SELECT c.city, p.category,
    COUNT(*) AS orders, SUM(f.amount) AS revenue
FROM fact_sales AS f
JOIN dim_customer AS c USING (customer_key)
JOIN dim_product AS p USING (product_id)
GROUP BY c.city, p.category
ORDER BY revenue DESC
LIMIT 5;