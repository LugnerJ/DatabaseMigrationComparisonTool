-- Reproducer for state_mismatch__infoschemacolumns__value_diff__numeric_precision_radix__3e40ef8a
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_precision_radix
-- Reduced from V20260929_133254__.sql: 54 -> 6 statements mechanically, then refined with LLM to 1 statements, 58 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE VIEW order_details_summary AS SELECT EXTRACT(DAY FROM TIMESTAMP '2024-01-01');
