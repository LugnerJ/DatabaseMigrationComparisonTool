-- Reproducer for cedar_failure__0a000__insert__not_yet_supported_format_pattern_yyyymmd__59ecd32f
-- Signature: CEDAR_FAILURE|0A000|INSERT|Not yet supported format pattern: YYYYMMDDHH24MISS*error: MS*
-- Reduced from V20260702_150415__.sql: 135 -> 3 statements mechanically, then refined with LLM to 2 statements, 32 oracle runs, 20 LLM calls (4 accepted)
-- Postgres runs every statement cleanly

CREATE TABLE t(c TEXT);

INSERT INTO t SELECT to_char(now(),'YYYYMMDDHH24MISSMS');
