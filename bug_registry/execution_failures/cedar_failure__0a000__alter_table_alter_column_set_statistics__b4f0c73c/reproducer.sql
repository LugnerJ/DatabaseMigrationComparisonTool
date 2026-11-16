-- Reproducer for cedar_failure__0a000__alter_table_alter_column_set_statistics__b4f0c73c
-- Signature: CEDAR_FAILURE|0A000|ALTER TABLE ALTER COLUMN SET STATISTICS|ALTER COLUMN ... SET STATISTICS not implemented yet
-- Reduced from V20260918_134523__.sql: 55 -> 2 statements, 22 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE users (
    username VARCHAR(50)
);

ALTER TABLE users ALTER COLUMN username SET STATISTICS 1000;
