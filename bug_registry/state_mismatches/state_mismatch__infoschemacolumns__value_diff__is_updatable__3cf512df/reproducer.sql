-- Reproducer for state_mismatch__infoschemacolumns__value_diff__is_updatable__3cf512df
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|is_updatable
-- Reduced from V20260929_123751__.sql: 46 -> 2 statements mechanically, then refined with LLM to 2 statements, 32 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(a INT);

CREATE VIEW employee_public_info AS SELECT*FROM t;
