-- Reproducer for cedar_failure__42846__alter_table_alter_column_type__column_cannot_be_cast_automatically_to_t__cd85f309
-- Signature: CEDAR_FAILURE|42846|ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type smallint
-- Reduced from V20260918_133038__.sql: 31 -> 2 statements, 30 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    performance_score INTEGER
);

ALTER TABLE employees ALTER COLUMN performance_score SET DATA TYPE SMALLINT;
