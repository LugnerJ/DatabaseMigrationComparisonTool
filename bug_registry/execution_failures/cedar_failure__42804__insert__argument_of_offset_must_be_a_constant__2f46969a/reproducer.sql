-- Reproducer for cedar_failure__42804__insert__argument_of_offset_must_be_a_constant__2f46969a
-- Signature: CEDAR_FAILURE|42804|INSERT|argument of OFFSET must be a constant
-- Reduced from V20260702_154709__.sql: 64 -> 5 statements mechanically, then refined with LLM to 2 statements, 47 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(a INT);

INSERT INTO t SELECT 1 FROM LATERAL (SELECT generate_series(1,2)n)s JOIN LATERAL (SELECT a FROM t LIMIT 1 OFFSET s.n-1)u ON 1=1;
