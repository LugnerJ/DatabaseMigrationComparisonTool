-- Reproducer for state_mismatch__pg_constraint__value_diff__conkey__f2957ccc
-- Signature: STATE_MISMATCH|pg_constraint|VALUE_DIFF|conkey
-- Reduced from V20260701_165453__.sql: 53 -> 2 statements, 140 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA app_core;

CREATE TABLE app_core.inventory_batches (
    quantity_on_hand NUMERIC(18,4),
    quantity_reserved NUMERIC(18,4),
    CONSTRAINT inventory_batches_qty_chk CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0 AND quantity_reserved <= quantity_on_hand)
);
