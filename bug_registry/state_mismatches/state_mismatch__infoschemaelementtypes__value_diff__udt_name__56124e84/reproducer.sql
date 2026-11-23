-- Reproducer for state_mismatch__infoschemaelementtypes__value_diff__udt_name__56124e84
-- Signature: STATE_MISMATCH|InfoSchemaElementTypes|VALUE_DIFF|udt_name
-- Reduced from V20260813_133214__.sql: 62 -> 1 statements, 41 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE tasks (
    tags VARCHAR(100)[]
);
