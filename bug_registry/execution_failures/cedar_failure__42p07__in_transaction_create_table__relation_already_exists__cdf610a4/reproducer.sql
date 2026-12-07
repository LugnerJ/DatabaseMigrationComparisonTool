-- Reproducer for cedar_failure__42p07__in_transaction_create_table__relation_already_exists__cdf610a4
-- Signature: CEDAR_FAILURE|42P07|IN TRANSACTION: CREATE TABLE|relation "?" already exists
-- Reduced from V20260918_140829__.sql: 91 -> 3 statements mechanically, then refined with LLM to 3 statements, 47 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t(i INT PRIMARY KEY);

CREATE TABLE a(i INT,CONSTRAINT f FOREIGN KEY(i)REFERENCES t(i));

CREATE TABLE b(i INT,CONSTRAINT f FOREIGN KEY(i)REFERENCES t(i));
