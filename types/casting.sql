SELECT '42'::int + 1 AS int_math,
    CAST('19.99' AS NUMERIC(10, 2)) AS price,
    '2026-03-15'::date + 30 AS plus_30_days,
    7 / 2 AS int_division,
    0.1 + 0.2 AS numeric_sum,
    0.1::float8 + 0.2::float8 AS float_sum;