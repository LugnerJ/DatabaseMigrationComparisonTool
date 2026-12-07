-- Reproducer for cedar_failure__42883__in_transaction_insert__unsupported_argument_types_numeric_unkno__5f941ca9
-- Signature: CEDAR_FAILURE|42883|IN TRANSACTION: INSERT|unsupported argument types (numeric(?,?), unknown) in call to to_char
-- Reduced from V20260929_132439__.sql: 54 -> 6 statements mechanically, then refined with LLM to 3 statements, 43 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t (a NUMERIC, b INTEGER);

CREATE TABLE l (n TEXT);

INSERT INTO l SELECT TO_CHAR(SUM(a * b), '999') FROM t;
