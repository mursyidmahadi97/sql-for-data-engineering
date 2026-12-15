DROP TABLE IF EXISTS payments;

CREATE TABLE payments (
    payment_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders (order_id),
    amount NUMERIC(10, 2) NOT NULL CHECK (amount > 0),
    method TEXT NOT NULL CHECK (method IN ('card', 'cash', 'wallet')),
    paid_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    UNIQUE (order_id)
);

INSERT INTO payments (order_id, amount, method)
VALUES (1, 59.90, 'card'), (2, 239.60, 'wallet');

SELECT payment_id, order_id, amount, method FROM payments;