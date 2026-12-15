\set ON_ERROR_STOP on
SELECT check_name, failures,
    CASE WHEN failures = 0 THEN 'PASS' ELSE 'FAIL' END AS result
FROM dq_results;

DO $$
BEGIN
    IF EXISTS (SELECT 1 FROM dq_results WHERE failures > 0) THEN
        RAISE EXCEPTION 'data quality checks failed';
    END IF;
END $$;