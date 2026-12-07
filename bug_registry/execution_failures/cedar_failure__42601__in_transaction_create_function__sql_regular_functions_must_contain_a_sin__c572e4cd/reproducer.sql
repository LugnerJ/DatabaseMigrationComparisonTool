-- Reproducer for cedar_failure__42601__in_transaction_create_function__sql_regular_functions_must_contain_a_sin__c572e4cd
-- Signature: CEDAR_FAILURE|42601|IN TRANSACTION: CREATE FUNCTION|SQL regular functions must contain a single scalar select expression
-- Reduced from V20260820_152052__.sql: 100 -> 2 statements mechanically, then refined with LLM to 2 statements, 24 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t(x numeric);

CREATE OR REPLACE FUNCTION f(int) RETURNS numeric LANGUAGE SQL AS $$ SELECT SUM(x) FROM t $$;
