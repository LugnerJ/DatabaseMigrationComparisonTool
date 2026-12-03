-- Reproducer for cedar_failure__42704__in_transaction_create_table__type_does_not_exist__37eae6fe
-- Signature: CEDAR_FAILURE|42704|IN TRANSACTION: CREATE TABLE|type "?" does not exist
-- Reduced from V20260701_170049__.sql: 68 -> 2 statements, 37 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE SCHEMA app_core;

CREATE TABLE app_core.warehouses (
    geolocation POINT
);
