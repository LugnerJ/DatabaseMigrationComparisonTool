-- Reproducer for cedar_failure__0lp01__in_transaction_grant_on_table__invalid_privilege_type_insert_delete_tru__37990bd0
-- Signature: CEDAR_FAILURE|0LP01|IN TRANSACTION: GRANT ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
-- Reduced from V20260918_170108__.sql: 79 -> 12 statements mechanically, then refined with LLM to 3 statements, 35 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE USER u;

CREATE SEQUENCE s;

GRANT ALL ON s TO u;
