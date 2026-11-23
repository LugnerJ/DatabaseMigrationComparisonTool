-- Reproducer for cedar_failure__0a000__insert__user_provided_literals_are_not_yet_suppo__74738db9
-- Signature: CEDAR_FAILURE|0A000|INSERT|User provided literals are not yet supported: YYYY*error*_MM_DD_HH24_MI_SS_MS
-- Reduced from V20260702_155302__.sql: 72 -> 3 statements mechanically, then refined with LLM to 2 statements, 29 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(s text);

INSERT INTO t SELECT TO_CHAR(NOW(),'YYYY_MM_DD_HH24_MI_SS_MS');
