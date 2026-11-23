-- Reproducer for cedar_failure__0a000__insert__not_yet_supported_format_pattern_yyyymmd__2a7454d1
-- Signature: CEDAR_FAILURE|0A000|INSERT|Not yet supported format pattern: YYYYMMDDHH24MISS*error: US*
-- Reduced from V20260702_153600__.sql: 88 -> 3 statements mechanically, then refined with LLM to 2 statements, 30 oracle runs, 20 LLM calls (3 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c TEXT);

INSERT INTO t SELECT to_char(now(),'YYYYMMDDHH24MISSUS');
