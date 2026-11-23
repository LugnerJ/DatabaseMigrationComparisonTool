-- Reproducer for cedar_failure__42883__create_table__unknown_function_or_overload_json_strip__25786dd2
-- Signature: CEDAR_FAILURE|42883|CREATE TABLE|unknown function or overload json_strip_nulls(json)
-- Reduced from V20260701_170457__.sql: 57 -> 2 statements mechanically, then refined with LLM to 1 statements, 10 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t (p JSON DEFAULT json_strip_nulls(json_build_object('a', 1)));
