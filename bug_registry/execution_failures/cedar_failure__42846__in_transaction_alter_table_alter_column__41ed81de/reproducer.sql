-- Reproducer for cedar_failure__42846__in_transaction_alter_table_alter_column__41ed81de
-- Signature: CEDAR_FAILURE|42846|IN TRANSACTION: ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type varchar(?)
-- Reduced from V20261126_122357__.sql: 82 -> 2 statements, 48 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE tasks (
    priority INTEGER
);

ALTER TABLE tasks ALTER COLUMN priority TYPE VARCHAR(20);
