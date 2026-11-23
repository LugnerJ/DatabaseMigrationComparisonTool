-- Reproducer for cedar_failure__42883__update__unsupported_argument_types_integer_unkno__09889f04
-- Signature: CEDAR_FAILURE|42883|UPDATE|unsupported argument types (integer, unknown) in call to to_char
-- Reduced from V20260923_084832__.sql: 49 -> 3 statements mechanically, then refined with LLM to 2 statements, 25 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(f INT);

UPDATE t SET f=TO_CHAR(f,'999')::INT;
