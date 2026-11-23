-- Reproducer for state_mismatch__infoschemacolumns__value_diff__is_nullable__0f1a720a
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_nullable
-- Reduced from V20260813_123426__.sql: 62 -> 2 statements, 40 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    id SERIAL
);

CREATE TABLE archive_employees AS SELECT * FROM employees WHERE 1=0;
