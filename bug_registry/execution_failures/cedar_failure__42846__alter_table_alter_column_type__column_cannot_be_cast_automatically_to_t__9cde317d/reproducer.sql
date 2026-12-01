-- Reproducer for cedar_failure__42846__alter_table_alter_column_type__column_cannot_be_cast_automatically_to_t__9cde317d
-- Signature: CEDAR_FAILURE|42846|ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type bigint
-- Reduced from V20261126_125347__.sql: 57 -> 2 statements, 18 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE departments (
    budget NUMERIC(15, 2)
);

ALTER TABLE departments ALTER COLUMN budget SET DATA TYPE BIGINT;
