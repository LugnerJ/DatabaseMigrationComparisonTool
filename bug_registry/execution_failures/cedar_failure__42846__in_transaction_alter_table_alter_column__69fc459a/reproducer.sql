-- Reproducer for cedar_failure__42846__in_transaction_alter_table_alter_column__69fc459a
-- Signature: CEDAR_FAILURE|42846|IN TRANSACTION: ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type numeric(?,?)
-- Reduced from V20261126_124209__.sql: 61 -> 2 statements, 53 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE project_members (
    contribution_score FLOAT
);

ALTER TABLE project_members ALTER COLUMN contribution_score TYPE NUMERIC(5, 2);
