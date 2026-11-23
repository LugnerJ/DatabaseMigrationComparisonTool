-- Reproducer for cedar_failure__0lp01__revoke_on_table__invalid_privilege_type_insert_delete_tru__d31a808a
-- Signature: CEDAR_FAILURE|0LP01|REVOKE ON TABLE|invalid privilege type INSERT, DELETE, TRUNCATE, REFERENCES, TRIGGER
-- Reduced from V20260918_155655__.sql: 53 -> 12 statements mechanically, then refined with LLM to 4 statements, 45 oracle runs, 20 LLM calls (1 accepted)
-- Postgres runs every statement cleanly

CREATE ROLE app_reader;

CREATE TABLE t1 (id BIGSERIAL);

CREATE TABLE t2 (id BIGSERIAL);

REVOKE ALL PRIVILEGES ON t1_id_seq, t2_id_seq FROM app_reader;
