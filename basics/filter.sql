SELECT customer_id, name, city, signup_date
FROM customers
WHERE city IN ('Lahore', 'Berlin')
    AND signup_date BETWEEN '2025-03-01' AND '2025-03-31'
ORDER BY signup_date DESC;