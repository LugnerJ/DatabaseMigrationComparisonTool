-- Reproducer for cedar_failure__0lp01__grant_on_table__invalid_privilege_type_insert_delete_tru__72c9e252
-- Signature: CEDAR_FAILURE|0LP01|GRANT ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
-- Reduced from V20260918_170108__.sql: 79 -> 12 statements mechanically, then refined with LLM to 3 statements, 32 oracle runs, 3 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE ROLE u;

CREATE SEQUENCE s;

GRANT ALL ON s TO u;
