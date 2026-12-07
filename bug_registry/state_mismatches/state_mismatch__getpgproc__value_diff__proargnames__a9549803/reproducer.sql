-- Reproducer for state_mismatch__getpgproc__value_diff__proargnames__a9549803
-- Signature: STATE_MISMATCH|getPgProc|VALUE_DIFF|proargnames
-- Reduced from V20260820_153405__.sql: 54 -> 5 statements mechanically, then refined with LLM to 2 statements, 63 oracle runs, 20 LLM calls (7 accepted)
-- Postgres runs every statement cleanly

CREATE VIEW v AS SELECT 1 a;

CREATE FUNCTION f(p int)RETURNS TABLE(a int)AS 'SELECT*FROM v WHERE a=p'LANGUAGE sql;
