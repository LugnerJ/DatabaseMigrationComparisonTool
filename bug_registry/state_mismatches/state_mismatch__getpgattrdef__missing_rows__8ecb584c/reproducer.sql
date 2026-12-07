-- Reproducer for state_mismatch__getpgattrdef__missing_rows__8ecb584c
-- Signature: STATE_MISMATCH|getPgAttrDef|MISSING_ROWS|
-- Reduced from V20260720_230722__.sql: 34 -> 2 statements, 34 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees ();

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
