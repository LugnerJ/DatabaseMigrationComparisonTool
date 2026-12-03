-- Reproducer for cedar_failure__xx000__alter_table_add_column__bad_optional_access__c5c6ba1f
-- Signature: CEDAR_FAILURE|XX000|ALTER TABLE ADD COLUMN|bad optional access
-- Reduced from V20260804_152310__.sql: 154 -> 2 statements, 49 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    id SERIAL PRIMARY KEY
);

ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(id);
