-- Reproducer for state_mismatch__infoschemacolumns__value_diff__numeric_precision__e1ce1fcc
-- Signature: STATE_MISMATCH|infoSchemaColumns|VALUE_DIFF|numeric_precision
-- Reduced from V20260720_161509__.sql: 49 -> 4 statements mechanically, then refined with LLM to 2 statements, 38 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c NUMERIC);

SELECT*FROM information_schema.columns WHERE table_name='t';
