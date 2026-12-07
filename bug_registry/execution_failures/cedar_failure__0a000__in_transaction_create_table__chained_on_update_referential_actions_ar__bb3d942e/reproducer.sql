-- Reproducer for cedar_failure__0a000__in_transaction_create_table__chained_on_update_referential_actions_ar__bb3d942e
-- Signature: CEDAR_FAILURE|0A000|IN TRANSACTION: CREATE TABLE|chained ON UPDATE referential actions are not supported: the referenced column is itself updated by another ON UPDATE CASCADE/SET NULL/SET DEFAULT constraint
-- Reduced from V20260701_104252__.sql: 18 -> 4 statements mechanically, then refined with LLM to 3 statements, 96 oracle runs, 20 LLM calls (5 accepted)
-- Postgres runs every statement cleanly
-- Run inside BEGIN ... ROLLBACK: afterwards the database must be as before

CREATE TABLE t(a int PRIMARY KEY);

CREATE TABLE u(a int PRIMARY KEY REFERENCES t ON UPDATE CASCADE);

CREATE TABLE v(a int REFERENCES u ON UPDATE CASCADE);
