DROP TABLE IF EXISTS events;
CREATE TABLE events AS
SELECT order_id, status, ordered_at AS loaded_at
FROM orders WHERE order_id <= 3
UNION ALL
SELECT order_id, 'returned', ordered_at + INTERVAL '1 day'
FROM orders WHERE order_id <= 2;

SELECT * FROM events ORDER BY order_id, loaded_at;

SELECT order_id, status, loaded_at
FROM (
    SELECT *, ROW_NUMBER() OVER (
        PARTITION BY order_id ORDER BY loaded_at DESC
    ) AS rn
    FROM events
) AS t
WHERE rn = 1
ORDER BY order_id;