-- Reproducer for cedar_failure__42883__create_table__unknown_function_or_overload_jsonb_typeo__9a242990
-- Signature: CEDAR_FAILURE|42883|CREATE TABLE|unknown function or overload jsonb_typeof(jsonb)
-- Reduced from V20260929_132323__.sql: 49 -> 1 statements, 24 oracle runs
-- Postgres runs every statement cleanly

CREATE TABLE customers (
    additional_metadata JSONB,
    CONSTRAINT chk_metadata CHECK (jsonb_typeof(additional_metadata) = 'object')
);
