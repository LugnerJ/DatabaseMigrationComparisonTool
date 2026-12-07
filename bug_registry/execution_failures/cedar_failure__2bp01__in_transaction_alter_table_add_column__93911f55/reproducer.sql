-- Reproducer for cedar_failure__2bp01__in_transaction_alter_table_add_column__93911f55
-- Signature: CEDAR_FAILURE|2BP01|IN TRANSACTION: ALTER TABLE ADD COLUMN|cannot add column to table "?" because other objects depend on it
-- Reduced from V20260820_182531__.sql: 81 -> 4 statements mechanically, then refined with LLM to 3 statements, 36 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t();

CREATE VIEW v AS SELECT*FROM t;

ALTER TABLE t ADD b int;
