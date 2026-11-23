-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_numeric_unkno__41edd802
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (numeric(?,?), unknown) in call to to_char
-- Reduced from V20260720_161354__.sql: 35 -> 4 statements mechanically, then refined with LLM to 2 statements, 42 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(s NUMERIC(12,2), m TEXT);

INSERT INTO t(m) SELECT TO_CHAR(s, 'FM999,999.00') FROM t;
