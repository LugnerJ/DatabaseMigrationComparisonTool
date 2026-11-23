-- Reproducer for state_mismatch__infoschemacolumns__value_diff__udt_name__64f102d8
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|udt_name
-- Reduced from V20260929_133254__.sql: 54 -> 6 statements mechanically, then refined with LLM to 1 statements, 64 oracle runs, 20 LLM calls (7 accepted)
-- Postgres runs every statement cleanly

CREATE VIEW v AS SELECT ROUND(1);
