-- Reproducer for state_mismatch__getpgattrdef__missing_rows__8ecb584c
-- Signature: STATE_MISMATCH|getPgAttrDef|MISSING_ROWS|
-- Reduced from V20260923_085021__.sql: 37 -> 2 statements, 24 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers ();

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100) DEFAULT NULL;
