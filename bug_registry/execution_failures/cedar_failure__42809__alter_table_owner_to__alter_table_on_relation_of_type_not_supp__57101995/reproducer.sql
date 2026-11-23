-- Reproducer for cedar_failure__42809__alter_table_owner_to__alter_table_on_relation_of_type_not_supp__57101995
-- Signature: CEDAR_FAILURE|42809|ALTER TABLE OWNER TO|ALTER TABLE "?" on relation of type "?" not supported
-- Reduced from V20260625_155605__.sql: 22 -> 5 statements mechanically, then refined with LLM to 3 statements, 23 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE ROLE r;

CREATE VIEW v AS SELECT 1;

ALTER TABLE v OWNER TO r;
