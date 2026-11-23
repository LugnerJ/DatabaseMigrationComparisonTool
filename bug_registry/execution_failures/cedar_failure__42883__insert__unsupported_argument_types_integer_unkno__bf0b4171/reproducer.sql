-- Reproducer for cedar_failure__42883__insert__unsupported_argument_types_integer_unkno__bf0b4171
-- Signature: CEDAR_FAILURE|42883|INSERT|unsupported argument types (integer, unknown) in call to to_char
-- Reduced from V20261001_110317__.sql: 35 -> 2 statements mechanically, then refined with LLM to 2 statements, 47 oracle runs, 20 LLM calls (6 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c TEXT);

INSERT INTO t SELECT TO_CHAR(1,'');
