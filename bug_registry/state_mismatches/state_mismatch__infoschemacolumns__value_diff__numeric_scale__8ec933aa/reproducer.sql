-- Reproducer for state_mismatch__infoschemacolumns__value_diff__numeric_scale__8ec933aa
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_scale
-- Reduced from V20260929_135701__.sql: 43 -> 6 statements mechanically, then refined with LLM to 2 statements, 49 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(a NUMERIC);

CREATE VIEW v AS SELECT SUM(a),AVG(a)FROM t;
