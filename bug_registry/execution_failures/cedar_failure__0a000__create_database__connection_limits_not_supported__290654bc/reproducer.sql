-- Reproducer for cedar_failure__0a000__create_database__connection_limits_not_supported__290654bc
-- Signature: CEDAR_FAILURE|0A000|CREATE DATABASE|connection limits not supported
-- Reduced from V20260821_120637__.sql: 44 -> 2 statements mechanically, then refined with LLM to 1 statements, 7 oracle runs, 20 LLM calls (2 accepted)
-- Postgres runs every statement cleanly

CREATE DATABASE a CONNECTION LIMIT 0;
