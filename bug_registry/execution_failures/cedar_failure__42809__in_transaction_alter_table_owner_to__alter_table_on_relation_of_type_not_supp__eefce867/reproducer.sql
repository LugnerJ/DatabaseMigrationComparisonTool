-- Reproducer for cedar_failure__42809__in_transaction_alter_table_owner_to__alter_table_on_relation_of_type_not_supp__eefce867
-- Signature: CEDAR_FAILURE|42809|IN TRANSACTION: ALTER TABLE OWNER TO|ALTER TABLE "?" on relation of type "?" not supported
-- Reduced from V20260625_155605__.sql: 22 -> 5 statements mechanically, then refined with LLM to 2 statements, 23 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE VIEW v AS SELECT 1;

ALTER TABLE v OWNER TO CURRENT_USER;
