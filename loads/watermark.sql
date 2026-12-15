CREATE TABLE IF NOT EXISTS etl_state (
    pipeline TEXT PRIMARY KEY,
    watermark TIMESTAMPTZ NOT NULL
);

INSERT INTO etl_state
SELECT 'orders', MAX(updated_at) FROM clean_orders
ON CONFLICT (pipeline) DO NOTHING;

SELECT * FROM etl_state