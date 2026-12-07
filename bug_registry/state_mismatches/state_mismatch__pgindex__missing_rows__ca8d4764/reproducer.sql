-- Reproducer for state_mismatch__pgindex__missing_rows__ca8d4764
-- Signature: STATE_MISMATCH|pgIndex|MISSING_ROWS|
-- Reduced from V20260702_150059__.sql: 65 -> 1 statements, 161 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE inventory_batches (
    tenant_id BIGINT,
    product_id BIGINT,
    warehouse_id BIGINT,
    batch_number VARCHAR(80),
    UNIQUE (tenant_id, product_id, warehouse_id, batch_number)
);
