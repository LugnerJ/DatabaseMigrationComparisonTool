-- Reproducer for cedar_failure__0a000__create_table__chained_on_update_referential_actions_ar__af29f057
-- Signature: CEDAR_FAILURE|0A000|CREATE TABLE|chained ON UPDATE referential actions are not supported: the referenced column is itself updated by another ON UPDATE CASCADE/SET NULL/SET DEFAULT constraint
-- Reduced from V20260701_104252__.sql: 18 -> 4 statements mechanically, then refined with LLM to 3 statements, 45 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t1 (id int PRIMARY KEY);

CREATE TABLE t2 (a int PRIMARY KEY REFERENCES t1(id) ON UPDATE CASCADE);

CREATE TABLE t3 (a int REFERENCES t2(a) ON UPDATE CASCADE);
