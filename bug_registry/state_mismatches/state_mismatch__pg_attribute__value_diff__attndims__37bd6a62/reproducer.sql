-- Reproducer for state_mismatch__pg_attribute__value_diff__attndims__37bd6a62
-- Signature: STATE_MISMATCH|pg_attribute|VALUE_DIFF|attndims
-- Reduced from V20260701_160134__.sql: 24 -> 1 statements, 15 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE products
(
    tags        TEXT[]
);
