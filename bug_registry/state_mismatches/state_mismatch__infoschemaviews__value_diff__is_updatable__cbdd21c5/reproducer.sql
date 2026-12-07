-- Reproducer for state_mismatch__infoschemaviews__value_diff__is_updatable__cbdd21c5
-- Signature: STATE_MISMATCH|infoSchemaViews|VALUE_DIFF|is_updatable
-- Reduced from V20260625_120248__.sql: 11 -> 4 statements mechanically, then refined with LLM to 2 statements, 34 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c INT);

CREATE VIEW active_tasks AS SELECT*FROM t;
