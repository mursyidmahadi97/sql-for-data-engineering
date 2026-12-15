\pset null '(null)'

SELECT NULL = NULL AS equals,
    NULL IS NULL AS is_null,
    1 + NULL AS plus,
    COALESCE(NULL, 'fallback') AS coalesced;

SELECT COUNT(*) FILTER (WHERE quantity = NULL) AS wrong_way,
    COUNT(*) FILTER (WHERE quantity IS NULL) AS right_way
FROM orders;