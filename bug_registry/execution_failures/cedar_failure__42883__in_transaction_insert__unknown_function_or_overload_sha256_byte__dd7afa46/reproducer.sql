-- Reproducer for cedar_failure__42883__in_transaction_insert__unknown_function_or_overload_sha256_byte__dd7afa46
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: INSERT|unknown function or overload sha256(bytea)
-- Reduced from V20260929_114116__.sql: 47 -> 3 statements mechanically, then refined with LLM to 2 statements, 36 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t(c text);

INSERT INTO t SELECT encode(sha256(bytea 'a'),'hex');
