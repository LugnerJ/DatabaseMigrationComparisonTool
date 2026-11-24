-- Reproducer for state_mismatch__infoschemacolumns__query_failed__cedar_invalid_number_format_for_integer__0787d0d2
-- Signature: STATE_MISMATCH|infoSchemaColumns|QUERY_FAILED|cedar: invalid number format for integer: no digits found in "?"
-- Reduced from V20260702_192643__.sql: 45 -> 1 statements, 23 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE products (
    average_lead_time INTERVAL
);
