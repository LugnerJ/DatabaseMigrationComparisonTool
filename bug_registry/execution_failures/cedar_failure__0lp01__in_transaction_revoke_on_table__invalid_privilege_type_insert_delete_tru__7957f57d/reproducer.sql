-- Reproducer for cedar_failure__0lp01__in_transaction_revoke_on_table__invalid_privilege_type_insert_delete_tru__7957f57d
-- Signature: CEDAR_FAILURE|0LP01|IN TRANSACTION: REVOKE ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
-- Reduced from V20260918_155655__.sql: 53 -> 12 statements mechanically, then refined with LLM to 2 statements, 55 oracle runs, 20 LLM calls (5 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t(c SERIAL);

REVOKE ALL ON t_c_seq FROM PUBLIC;
