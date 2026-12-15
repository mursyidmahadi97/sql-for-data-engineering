CREATE TABLE IF NOT EXISTS daily_sales (
    day DATE PRIMARY KEY,
    orders INT NOT NULL,
    units INT NOT NULL
);