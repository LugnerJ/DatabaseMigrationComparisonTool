-- Reproducer for state_mismatch__getpgproc__value_diff__proargmodes__2c977ddd
-- Signature: STATE_MISMATCH|getPgProc|VALUE_DIFF|proargmodes
-- Reduced from V20260820_153405__.sql: 54 -> 5 statements mechanically, then refined with LLM to 1 statements, 67 oracle runs, 20 LLM calls (5 accepted)
-- Postgres runs every statement cleanly

CREATE FUNCTION f(p int) RETURNS TABLE(a int, b int) AS 'SELECT * FROM (SELECT 1, 2) t(a, b) WHERE a = p' LANGUAGE sql;
