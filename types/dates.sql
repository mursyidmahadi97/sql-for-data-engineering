SELECT now() AS utc_now,
    now() AT TIME ZONE 'Asia/Karachi' AS karachi_time,
    date_trunc('week', DATE '2026-03-18') AS week_start,
    DATE '2026-03-31' - DATE '2026-01-01' AS days;

SELECT COUNT(*) FILTER (
    WHERE ordered_at::date = '2026-03-01') AS utc_day,
    COUNT(*) FILTER (
        WHERE (ordered_at AT TIME ZONE 'Asia/Karachi')::date
        = '2026-03-01') AS karachi_day
FROM orders; 