-- Reproducer for state_mismatch__infoschemaparameters__missing_rows__68972067
-- Signature: STATE_MISMATCH|infoSchemaParameters|MISSING_ROWS|
-- Reduced from V20260820_153405__.sql: 54 -> 5 statements mechanically, then refined with LLM to 3 statements, 67 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(i bigint, r varchar);

CREATE VIEW v AS SELECT i AS order_id, r AS order_reference FROM t;

CREATE FUNCTION f(p bigint) RETURNS TABLE(order_id bigint, order_reference varchar) LANGUAGE sql AS $$ SELECT * FROM v WHERE v.order_id = p $$;
