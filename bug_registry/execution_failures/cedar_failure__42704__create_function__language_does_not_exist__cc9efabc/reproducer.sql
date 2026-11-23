-- Reproducer for cedar_failure__42704__create_function__language_does_not_exist__cc9efabc
-- Signature: CEDAR_FAILURE|42704|CREATE FUNCTION|language "?" does not exist
-- Reduced from V20260929_134655__.sql: 40 -> 1 statements mechanically, then refined with LLM to 1 statements, 13 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE FUNCTION f()RETURNS void AS'BEGIN END'LANGUAGE plpgsql;
