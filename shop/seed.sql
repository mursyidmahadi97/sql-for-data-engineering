SET seed = 0.42;

INSERT INTO products values
    ('P01', 'Keyboard', 'accessories', 49.00),
    ('P02', 'Mouse', 'accessories', 19.50),
    ('P03', 'Monitor', 'display', 189.00),
    ('P04', 'Headset', 'audio', 59.00),
    ('P05', 'Webcam', 'video', 74.00);

INSERT INTO customers
SELECT i,
    'Customer ' || i,
    (ARRAY['Lahore', 'Austin', 'Berlin', 'Nairobi', 'Lima'])
        [1 + floor(random() * 5)::int],
    DATE '2025-01-01' + floor(random() * 365)::int
FROM generate_series(1,200) AS i;

INSERT INTO orders
SELECT i,
    CASE WHEN random() < 0.03 THEN NULL
        ELSE 1 + floor(random() * 180)::int END,
    'P0' || (1 + floor(random() * 4)::int),
    CASE WHEN random() < 0.02 THEN NULL
        ELSE 1 + floor(random() * 5)::int END,
    (ARRAY['placed', 'shipped', 'delivered', 'cancelled'])
        [1 + floor(random() * 4)::int],
    date_trunc('second', TIMESTAMPTZ '2026-01-01' 
        + random() * INTERVAL '270 days')
FROM generate_series(1, 5000) AS i;