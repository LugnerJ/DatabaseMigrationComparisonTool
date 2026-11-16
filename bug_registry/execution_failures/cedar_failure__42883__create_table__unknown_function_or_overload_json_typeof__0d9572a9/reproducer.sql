-- Reproducer for cedar_failure__42883__create_table__unknown_function_or_overload_json_typeof__0d9572a9
-- Signature: CEDAR_FAILURE|42883|CREATE TABLE|unknown function or overload json_typeof(json)
-- Reduced from V20260701_165725__.sql: 66 -> 2 statements, 62 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA app;

CREATE TABLE app.tenants (
    metadata JSON,
    CHECK (json_typeof(metadata) = 'object')
);
