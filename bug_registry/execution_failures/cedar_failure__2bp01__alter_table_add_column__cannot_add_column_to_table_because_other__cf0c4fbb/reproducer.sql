-- Reproducer for cedar_failure__2bp01__alter_table_add_column__cannot_add_column_to_table_because_other__cf0c4fbb
-- Signature: CEDAR_FAILURE|2BP01|ALTER TABLE ADD COLUMN|cannot add column to table "?" because other objects depend on it
-- Reduced from V20260929_115420__.sql: 62 -> 6 statements mechanically, then refined with LLM to 3 statements, 46 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE products();

CREATE VIEW v AS SELECT * FROM products;

ALTER TABLE products ADD COLUMN x BOOLEAN;
