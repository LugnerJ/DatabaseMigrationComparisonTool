-- Reproducer for cedar_failure__42883__select__unknown_function_or_overload_pg_sleep_in__6074b80d
-- Signature: CEDAR_FAILURE|42883|SELECT|unknown function or overload pg_sleep(integer)
-- Reduced from V20261126_124124__.sql: 64 -> 1 statements, 17 oracle runs
-- Postgres runs every statement cleanly

SELECT pg_sleep(0);
