-- Reproducer for state_mismatch__pg_attribute__value_diff__attnotnull__40caf0e0
-- Signature: STATE_MISMATCH|pg_attribute|VALUE_DIFF|attnotnull
-- Reduced from V20260813_123426__.sql: 62 -> 2 statements, 40 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    id SERIAL
);

CREATE TABLE archive_employees AS SELECT * FROM employees WHERE 1=0;
