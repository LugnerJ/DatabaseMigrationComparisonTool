-- Reproducer for cedar_failure__3f000__in_transaction_drop_function__schema_does_not_exist__57cea12b
-- Signature: CEDAR_FAILURE|3F000|IN TRANSACTION: DROP FUNCTION|schema "?" does not exist
-- Reduced from V20261112_150531__.sql: 97 -> 1 statements, 7 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

DROP FUNCTION IF EXISTS app_migration.fn_order_total(bigint);
