-- Reproducer for cedar_failure__42601__insert__subqueries_are_not_supported_in_the_curr__ea0da9c1
-- Signature: CEDAR_FAILURE|42601|INSERT|subqueries are not supported in the current context
-- Reduced from V20261112_153631__.sql: 51 -> 3 statements mechanically, then refined with LLM to 3 statements, 42 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE d(i int);

CREATE TABLE e(i int);

INSERT INTO e VALUES((SELECT i FROM d)),(0);
