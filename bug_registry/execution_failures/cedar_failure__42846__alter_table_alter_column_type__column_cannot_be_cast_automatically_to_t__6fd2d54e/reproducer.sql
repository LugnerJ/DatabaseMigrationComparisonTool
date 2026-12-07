-- Reproducer for cedar_failure__42846__alter_table_alter_column_type__column_cannot_be_cast_automatically_to_t__6fd2d54e
-- Signature: CEDAR_FAILURE|42846|ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type numeric(?,?)
-- Reduced from V20261126_124209__.sql: 61 -> 2 statements, 53 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE project_members (
    contribution_score FLOAT
);

ALTER TABLE project_members ALTER COLUMN contribution_score TYPE NUMERIC(5, 2);
