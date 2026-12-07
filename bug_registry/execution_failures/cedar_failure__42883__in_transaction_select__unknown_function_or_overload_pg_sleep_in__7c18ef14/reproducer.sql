-- Reproducer for cedar_failure__42883__in_transaction_select__unknown_function_or_overload_pg_sleep_in__7c18ef14
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: SELECT|unknown function or overload pg_sleep(integer)
-- Reduced from V20261126_124124__.sql: 64 -> 1 statements, 17 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

SELECT pg_sleep(0);
