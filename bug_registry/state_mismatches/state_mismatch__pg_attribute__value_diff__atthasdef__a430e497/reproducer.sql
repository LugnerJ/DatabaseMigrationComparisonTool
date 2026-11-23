-- Reproducer for state_mismatch__pg_attribute__value_diff__atthasdef__a430e497
-- Signature: STATE_MISMATCH|pg_attribute|VALUE_DIFF|atthasdef
-- Reduced from V20260929_142226__.sql: 62 -> 1 statements, 51 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE employees (
    identity_card_number VARCHAR(100) DEFAULT NULL
);
