-- 1. a single value: orders above average
SELECT COUNT(*) AS big_orders
FROM orders
WHERE quantity > (SELECT AVG(quantity) FROM orders);

-- 2. a list: orders from Lahore customers
SELECT COUNT(*) AS lahore_orders
FROM orders
WHERE customer_id IN (
    SELECT customer_id FROM customers WHERE city = 'Lahore'
);

-- 3. a table: average orders per customer
SELECT ROUND(AVG(n), 1) AS avg_orders
FROM (
    SELECT customer_id, COUNT(*) AS n
    FROM orders
    WHERE customer_id IS NOT NULL
    GROUP BY customer_id
) AS per_customer;