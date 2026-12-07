-- Reproducer for cedar_failure__42p01__in_transaction_select__relation_does_not_exist__1162e508
-- Signature: CEDAR_FAILURE|42P01|IN TRANSACTION: SELECT|relation "?" does not exist
-- Reduced from V20260918_134743__.sql: 162 -> 1 statements, 16 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

SELECT * FROM pg_stat_bgwriter;
