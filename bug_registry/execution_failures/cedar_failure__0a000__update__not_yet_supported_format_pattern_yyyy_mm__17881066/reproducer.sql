-- Reproducer for cedar_failure__0a000__update__not_yet_supported_format_pattern_yyyy_mm__17881066
-- Signature: CEDAR_FAILURE|0A000|UPDATE|Not yet supported format pattern: YYYY-MM-DD HH24:MI:SS *error: TZ*
-- Reduced from V20260929_144837__.sql: 56 -> 2 statements, 131 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE audit_logs (
    action_performed VARCHAR(100),
    table_affected VARCHAR(100),
    action_timestamp TIMESTAMP WITH TIME ZONE,
    old_values_summary TEXT,
    execution_duration_ms INT
);

UPDATE audit_logs
SET old_values_summary = CONCAT(
    'Action: ', action_performed, 
    ' | Table: ', table_affected, 
    ' | Executed at: ', TO_CHAR(action_timestamp, 'YYYY-MM-DD HH24:MI:SS TZ'),
    ' | Delay: ', COALESCE(execution_duration_ms::TEXT, 'N/A'), 'ms'
)
WHERE old_values_summary IS NULL;
