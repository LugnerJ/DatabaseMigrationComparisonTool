-- Reproducer for cedar_failure__0a000__insert__user_provided_literals_are_not_yet_suppo__1fd74c18
-- Signature: CEDAR_FAILURE|0A000|INSERT|User provided literals are not yet supported: YYYYMMDD*error*_HH24MISS
-- Reduced from V20260720_161304__.sql: 56 -> 2 statements mechanically, then refined with LLM to 2 statements, 26 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c text);

INSERT INTO t VALUES(TO_CHAR(NOW(),'YYYYMMDD_HH24MISS'));
