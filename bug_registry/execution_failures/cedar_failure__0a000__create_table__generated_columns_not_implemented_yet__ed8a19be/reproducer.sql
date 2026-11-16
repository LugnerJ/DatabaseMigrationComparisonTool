-- Reproducer for cedar_failure__0a000__create_table__generated_columns_not_implemented_yet__ed8a19be
-- Signature: CEDAR_FAILURE|0A000|CREATE TABLE|generated columns not implemented yet
-- Reduced from V20260918_192428__.sql: 59 -> 1 statements, 84 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE order_items (
    quantity INTEGER,
    unit_price NUMERIC(10, 2),
    line_total NUMERIC(12, 2) GENERATED ALWAYS AS (quantity * unit_price) STORED
);
