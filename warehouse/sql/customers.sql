UPDATE core.customers AS d
SET valid_to = current_setting('etl.day')::date, is_current = false
FROM staging.customers AS s
WHERE d.customer_id = s.customer_id
    AND d.is_current
    AND (d.name, d.city) IS DISTINCT FROM (s.name, s.city)
    AND current_setting('etl.day')::date >= (
        SELECT MAX(valid_from) FROM core.customers);

INSERT INTO core.customers (customer_id, name, city, valid_from)
SELECT s.customer_id, s.name, s.city, current_setting('etl.day')::date
FROM staging.customers AS s
LEFT JOIN core.customers AS d
    ON d.customer_id = s.customer_id AND d.is_current
WHERE d.customer_id IS NULL;

TRUNCATE staging.customers;