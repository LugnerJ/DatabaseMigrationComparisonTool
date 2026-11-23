-- Reproducer for cedar_failure__0a000__update__not_yet_supported_format_pattern_yyyy_mm__17881066
-- Signature: CEDAR_FAILURE|0A000|UPDATE|Not yet supported format pattern: YYYY-MM-DD HH24:MI:SS *error: TZ*
-- Reduced from V20260929_144837__.sql: 56 -> 2 statements mechanically, then refined with LLM to 2 statements, 32 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c text);

UPDATE t SET c=TO_CHAR(NOW(),'YYYY-MM-DD HH24:MI:SS TZ');
