-- Reproducer for cedar_failure__0a000__alter_table_alter_column_set_storage__alter_column_set_storage_not_implemented__1ff00128
-- Signature: CEDAR_FAILURE|0A000|ALTER TABLE ALTER COLUMN SET STORAGE|ALTER COLUMN ... SET STORAGE not implemented yet
-- Reduced from V20260813_123131__.sql: 47 -> 2 statements, 37 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE staff_members (
    first_name VARCHAR(100)
);

ALTER TABLE staff_members ALTER COLUMN first_name SET STORAGE EXTENDED;
