-- Reproducer for state_mismatch__infoschemaroutines__value_diff__data_type__927e0182
-- Signature: STATE_MISMATCH|infoSchemaRoutines|VALUE_DIFF|data_type
-- Reduced from V20260820_153405__.sql: 54 -> 5 statements mechanically, then refined with LLM to 3 statements, 78 oracle runs, 20 LLM calls (6 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c int);

CREATE VIEW v AS SELECT*FROM t;

CREATE FUNCTION f(p int)RETURNS TABLE(c int)AS 'SELECT*FROM v WHERE c=p'LANGUAGE sql;
