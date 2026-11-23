-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_double_precis__437c0ebc
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (double precision, unknown) in call to to_char
-- Reduced from V20260923_090325__.sql: 37 -> 2 statements mechanically, then refined with LLM to 2 statements, 48 oracle runs, 20 LLM calls (6 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c text);

INSERT INTO t VALUES(TO_CHAR(LN(10),'.'));
