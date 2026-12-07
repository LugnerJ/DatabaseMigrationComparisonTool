-- Reproducer for cedar_failure__42883__in_transaction_select__unknown_function_or_overload_pg_sleep_nu__112458c3
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: SELECT|unknown function or overload pg_sleep(numeric(?,?))
-- Reduced from V20261117_144937__.sql: 107 -> 1 statements, 16 oracle runs
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

SELECT pg_sleep(0.01);
