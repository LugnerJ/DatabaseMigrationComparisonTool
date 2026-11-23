-- Reproducer for state_mismatch__infoschemacolumns__value_diff__character_maximum_length__6a4babc0
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|character_maximum_length
-- Reduced from V20260720_163911__.sql: 51 -> 6 statements mechanically, then refined with LLM to 2 statements, 45 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c VARCHAR(200));

CREATE VIEW v_employee_project_summary AS SELECT MAX(c)latest_active_project FROM t;
