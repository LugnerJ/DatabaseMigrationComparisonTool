-- Reproducer for cedar_failure__42883__insert__unknown_function_or_overload_sha256_byte__d12da547
-- Signature: CEDAR_FAILURE|42883|INSERT|unknown function or overload sha256(bytea)
-- Reduced from V20260929_114116__.sql: 47 -> 3 statements mechanically, then refined with LLM to 2 statements, 43 oracle runs, 20 LLM calls (5 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c text);

INSERT INTO t SELECT sha256(''::bytea);
