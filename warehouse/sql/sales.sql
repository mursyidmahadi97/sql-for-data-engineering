CREATE TEMP TABLE touched ON COMMIT DROP AS
SELECT DISTINCT ordered_at::date AS sales_day
FROM core.orders
WHERE updated_at::date = current_setting('etl.day')::date;

DELETE FROM mart.daily_sales
WHERE sales_day IN (SELECT sales_day FROM touched);

INSERT INTO mart.daily_sales
SELECT o.ordered_at::date, c.city,
    COUNT(*), SUM(o.quantity * o.unit_price)
FROM core.orders AS o
JOIN core.customers AS c
    ON c.customer_id = o.customer_id
    AND o.ordered_at::date >= c.valid_from
    AND o.ordered_at::date < c.valid_to
WHERE o.ordered_at::date IN (SELECT sales_day FROM touched)
GROUP BY 1, 2;