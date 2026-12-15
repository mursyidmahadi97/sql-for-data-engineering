\set ON_ERROR_STOP on
BEGIN;

UPDATE dim_customer AS d
SET valid_to = :'day', is_current = false
FROM stg_customers AS s
WHERE d.customer_id = s.customer_id
    AND d.is_current
    AND (d.name, d.city) IS DISTINCT FROM (s.name, s.city);

INSERT INTO dim_customer (customer_id, name, city, valid_from)
SELECT s.customer_id, s.name, s.city, :'day'
FROM stg_customers AS s
LEFT JOIN  dim_customer AS d
ON d.customer_id = s.customer_id AND d.is_current
WHERE d.customer_id IS NULL;

TRUNCATE stg_customers;
SELECT COUNT(*) FILTER (WHERE is_current) AS current_rows,
    COUNT(*) AS all_versions FROM dim_customer;
COMMIT;