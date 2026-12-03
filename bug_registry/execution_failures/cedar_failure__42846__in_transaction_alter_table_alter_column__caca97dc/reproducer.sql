-- Reproducer for cedar_failure__42846__in_transaction_alter_table_alter_column__caca97dc
-- Signature: CEDAR_FAILURE|42846|IN TRANSACTION: ALTER TABLE ALTER COLUMN TYPE|column "?" cannot be cast automatically to type smallint
-- Reduced from V20260918_133038__.sql: 31 -> 2 statements, 30 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE employees (
    performance_score INTEGER
);

ALTER TABLE employees ALTER COLUMN performance_score SET DATA TYPE SMALLINT;
