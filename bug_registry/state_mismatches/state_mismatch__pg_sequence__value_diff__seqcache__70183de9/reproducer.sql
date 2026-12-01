-- Reproducer for state_mismatch__pg_sequence__value_diff__seqcache__70183de9
-- Signature: STATE_MISMATCH|pg_Sequence|VALUE_DIFF|seqcache
-- Reduced from V20260702_164254__.sql: 32 -> 1 statements, 15 oracle runs
-- Postgres runs every statement cleanly

CREATE SEQUENCE roles_id_seq AS integer START WITH 1 INCREMENT BY 1 MINVALUE 1 CACHE 10;
