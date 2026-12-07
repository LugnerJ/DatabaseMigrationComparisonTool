-- Reproducer for cedar_failure__42883__in_transaction_create_table__unknown_function_or_overload_json_strip__f7957c80
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: CREATE TABLE|unknown function or overload json_strip_nulls(json)
-- Reduced from V20260701_170457__.sql: 57 -> 2 statements mechanically, then refined with LLM to 1 statements, 14 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t(c JSON DEFAULT json_strip_nulls('{}'::json));
