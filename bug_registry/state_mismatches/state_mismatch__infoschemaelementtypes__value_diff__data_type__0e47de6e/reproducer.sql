-- Reproducer for state_mismatch__infoschemaelementtypes__value_diff__data_type__0e47de6e
-- Signature: STATE_MISMATCH|InfoSchemaElementTypes|VALUE_DIFF|data_type
-- Reduced from V20260813_133214__.sql: 62 -> 1 statements, 41 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE tasks (
    tags VARCHAR(100)[]
);
