-- Reproducer for state_mismatch__infoschema__value_diff__is_insertable_into__76be4107
-- Signature: STATE_MISMATCH|infoSchema|VALUE_DIFF|is_insertable_into
-- Reduced from V20260929_123751__.sql: 46 -> 2 statements mechanically, then refined with LLM to 2 statements, 31 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c int);

CREATE VIEW employee_public_info AS SELECT*FROM t;
