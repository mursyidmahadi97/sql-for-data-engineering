CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS core;
CREATE SCHEMA IF NOT EXISTS mart;

CREATE TABLE IF NOT EXISTS staging.orders (
    order_id TEXT, customer_id TEXT, product_id TEXT, quantity TEXT,
    unit_price TEXT, status TEXT, ordered_at TEXT, updated_at TEXT
);
CREATE TABLE IF NOT EXISTS staging.customers (
    customer_id INT, name TEXT, city TEXT
);

CREATE TABLE IF NOT EXISTS core.orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL,
    product_id TEXT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL,
    status TEXT NOT NULL,
    ordered_at TIMESTAMPTZ NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL
);
CREATE TABLE IF NOT EXISTS core.customers (
    customer_key BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id INT NOT NULL,
    name TEXT NOT NULL,
    city TEXT NOT NULL,
    valid_from DATE NOT NULL,
    valid_to DATE NOT NULL DEFAULT '9999-12-31',
    is_current BOOLEAN NOT NULL DEFAULT true
);
CREATE TABLE IF NOT EXISTS core.load_log (
    load_day DATE PRIMARY KEY,
    staged INT NOT NULL,
    rejected INT NOT NULL,
    loaded_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE IF NOT EXISTS mart.daily_sales (
    sales_day DATE,
    city TEXT,
    orders INT NOT NULL,
    revenue NUMERIC(12, 2) NOT NULL,
    PRIMARY KEY (sales_day, city)
);