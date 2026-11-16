-- Reproducer for cedar_failure__42p01__select__relation_does_not_exist__88721b57
-- Signature: CEDAR_FAILURE|42P01|SELECT|relation "?" does not exist
-- Reduced from V20260918_134743__.sql: 162 -> 1 statements, 16 oracle runs
-- Postgres runs every statement cleanly

SELECT * FROM pg_stat_bgwriter;
