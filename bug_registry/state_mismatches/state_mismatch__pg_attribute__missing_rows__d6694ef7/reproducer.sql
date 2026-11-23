-- Reproducer for state_mismatch__pg_attribute__missing_rows__d6694ef7
-- Signature: STATE_MISMATCH|pg_attribute|MISSING_ROWS|
-- Reduced from V20260918_164700__.sql: 80 -> 1 statements, 120 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customer_addresses (
    customer_id bigint,
    address_type varchar(20),
    address_line_one varchar(200),
    postal_code varchar(30),
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);
