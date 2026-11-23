-- Reproducer for cedar_failure__42804__insert__argument_of_limit_cast_floor_random_as_i__a010d512
-- Signature: CEDAR_FAILURE|42804|INSERT|argument of LIMIT CAST(FLOOR(RANDOM() * ?) + ? AS INT) must be a constant
-- Reduced from V20260929_124746__.sql: 63 -> 4 statements mechanically, then refined with LLM to 2 statements, 37 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(a INT);

INSERT INTO t SELECT 1 FROM (SELECT 1) AS o CROSS JOIN LATERAL (SELECT 1 LIMIT CAST(FLOOR(RANDOM() * 1) + 1 AS INT)) p;
