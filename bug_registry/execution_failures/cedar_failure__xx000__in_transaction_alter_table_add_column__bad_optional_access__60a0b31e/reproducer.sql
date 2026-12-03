-- Reproducer for cedar_failure__xx000__in_transaction_alter_table_add_column__bad_optional_access__60a0b31e
-- Signature: CEDAR_FAILURE|XX000|IN TRANSACTION: ALTER TABLE ADD COLUMN|bad optional access
-- Reduced from V20260804_152310__.sql: 154 -> 2 statements, 48 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE employees (
    id SERIAL PRIMARY KEY
);

ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
