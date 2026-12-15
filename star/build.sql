\set ON_ERROR_STOP on
BEGIN;
DROP TABLE IF EXISTS fact_sales, dim_date, dim_product;

CREATE TABLE dim_date AS
SELECT d::date AS date_key,
    to_char(d, 'Dy') AS day_name,
    EXTRACT(ISODOW FROM d) IN (6, 7) AS is_weekend,
    date_trunc('week', d)::date AS week_start
FROM generate_series(DATE '2026-10-01', DATE '2026-12-31', INTERVAL '1 day') AS d;
ALTER TABLE dim_date ADD PRIMARY KEY (date_key);

CREATE TABLE dim_product AS
SELECT product_id, name, category FROM products;
ALTER TABLE dim_product ADD PRIMARY KEY (product_id);

CREATE TABLE fact_sales AS
SELECT o.order_id,
    o.ordered_at::date AS date_key,
    c.customer_key,
    o.product_id,
    o.quantity,
    o.quantity * unit_price AS amount
FROM clean_orders AS o
JOIN dim_customer AS c
    ON c.customer_id = o.customer_id
    AND o.ordered_at::date >= c.valid_from
    AND o.ordered_at::date < c.valid_to;

SELECT (SELECT COUNT(*) FROM clean_orders) AS orders,
    (SELECT COUNT(*) FROM fact_sales) AS fact_rows;
COMMIT;