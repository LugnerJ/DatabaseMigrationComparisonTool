-- Reproducer for state_mismatch__infoschemacolumnudtusage__value_diff__udt_name__6f3980b3
-- Signature: STATE_MISMATCH|infoSchemaColumnUdtUsage|VALUE_DIFF|udt_name
-- Reduced from V20260929_133254__.sql: 54 -> 6 statements mechanically, then refined with LLM to 2 statements, 64 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c INTERVAL);

CREATE VIEW order_details_summary AS SELECT EXTRACT(DAY FROM c)processing_days FROM t;
