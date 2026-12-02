-- Reproducer for state_mismatch__pg_sequence__value_diff__seqmax__19ca9ec8
-- Signature: STATE_MISMATCH|pg_Sequence|VALUE_DIFF|seqmax
-- Reduced from V20260625_120357__.sql: 15 -> 1 statements, 13 oracle runs
-- Postgres runs every statement cleanly

CREATE SEQUENCE tasks_seq START 1;
