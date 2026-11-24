-- Reproducer for cedar_failure__42883__select__unknown_function_or_overload_pg_sleep_nu__23e3ae99
-- Signature: CEDAR_FAILURE|42883|SELECT|unknown function or overload pg_sleep(numeric(?,?))
-- Reduced from V20261117_144937__.sql: 107 -> 1 statements, 16 oracle runs
-- Postgres runs every statement cleanly

SELECT pg_sleep(0.01);
