-- Reproducer for state_mismatch__infoschemaroutines__value_diff__type_udt_name__ecd8bbd5
-- Signature: STATE_MISMATCH|infoSchemaRoutines|VALUE_DIFF|type_udt_name
-- Reduced from V20260820_153405__.sql: 54 -> 5 statements mechanically, then refined with LLM to 3 statements, 71 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c int);

CREATE VIEW v AS SELECT*FROM t;

CREATE FUNCTION f(p int) RETURNS TABLE(c int) LANGUAGE sql AS $$SELECT*FROM v WHERE c=p$$;
