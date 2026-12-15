BEGIN;

DELETE FROM daily_sales;

INSERT INTO daily_sales
SELECT ordered_at::date, COUNT(*), SUM(quantity)
FROM orders
GROUP BY 1;

COMMIT;