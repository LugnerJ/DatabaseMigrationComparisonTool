-- Reproducer for state_mismatch__infoschemaviews__value_diff__is_insertable_into__297af90b
-- Signature: STATE_MISMATCH|infoSchemaViews|VALUE_DIFF|is_insertable_into
-- Reduced from V20260625_120248__.sql: 11 -> 4 statements mechanically, then refined with LLM to 2 statements, 32 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c INT);

CREATE VIEW v AS SELECT*FROM t;
