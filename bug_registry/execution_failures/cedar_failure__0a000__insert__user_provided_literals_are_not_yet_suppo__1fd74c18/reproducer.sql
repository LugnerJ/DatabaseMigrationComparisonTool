-- Reproducer for cedar_failure__0a000__insert__user_provided_literals_are_not_yet_suppo__1fd74c18
-- Signature: CEDAR_FAILURE|0A000|INSERT|User provided literals are not yet supported: YYYYMMDD*error*_HH24MISS
-- Reduced from V20260720_161304__.sql: 56 -> 2 statements, 83 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE user_activity_metrics (
    user_name VARCHAR(100),
    action_performed VARCHAR(150),
    session_duration_minutes INTEGER,
    requests_processed NUMERIC(10, 2),
    anomaly_detected BOOLEAN,
    payload_metadata JSON
);

INSERT INTO user_activity_metrics (user_name, action_performed, session_duration_minutes, requests_processed, anomaly_detected, payload_metadata)
VALUES (
    'application_user',
    UPPER('inventory_sync_' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD_HH24MISS')),
    95,
    CAST(ABS(ROUND(CAST(SIN(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)) * 1000.00 AS numeric), 2)) AS NUMERIC),
    CASE 
        WHEN ABS(ROUND(CAST(SIN(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)) * 1000.00 AS numeric), 2)) > 800.00 THEN TRUE 
        ELSE FALSE 
    END,
    CAST('{"engine": "PostgreSQL 16", "process_pid": ' || pg_backend_pid() || '}' AS json)
);
