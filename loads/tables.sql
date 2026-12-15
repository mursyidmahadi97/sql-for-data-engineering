CREATE TABLE IF NOT EXISTS stg_orders (
    order_id TEXT, customer_id TEXT, product_id TEXT,
    quantity TEXT, unit_price TEXT, status TEXT,
    ordered_at TEXT, updated_at TEXT
);

CREATE TABLE IF NOT EXISTS clean_orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    status TEXT NOT NULL,
    ordered_at TIMESTAMPTZ NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL
);