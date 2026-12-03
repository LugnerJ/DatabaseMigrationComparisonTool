-- Reproducer for cedar_failure__42883__in_transaction_create_table__unknown_function_or_overload_json_typeof__d136c12e
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: CREATE TABLE|unknown function or overload json_typeof(json)
-- Reduced from V20260701_165725__.sql: 66 -> 2 statements, 62 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE SCHEMA app;

CREATE TABLE app.tenants (
    metadata JSON,
    CHECK (json_typeof(metadata) = 'object')
);
