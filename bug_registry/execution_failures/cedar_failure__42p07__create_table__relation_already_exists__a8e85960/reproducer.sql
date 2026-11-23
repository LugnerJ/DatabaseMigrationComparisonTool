-- Reproducer for cedar_failure__42p07__create_table__relation_already_exists__a8e85960
-- Signature: CEDAR_FAILURE|42P07|CREATE TABLE|relation "?" already exists
-- Reduced from V20260918_140829__.sql: 91 -> 3 statements mechanically, then refined with LLM to 3 statements, 40 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE a(i INT PRIMARY KEY);

CREATE TABLE b(j INT,CONSTRAINT fk_project FOREIGN KEY(j)REFERENCES a(i));

CREATE TABLE c(j INT,CONSTRAINT fk_project FOREIGN KEY(j)REFERENCES a(i));
