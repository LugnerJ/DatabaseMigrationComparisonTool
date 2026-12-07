-- Reproducer for state_mismatch__secondrun_privilegeenforcement__missing_rows__2e65ac38
-- Signature: STATE_MISMATCH|secondRun:privilegeEnforcement|MISSING_ROWS|
-- Reduced from V20260821_114330__.sql: 79 -> 11 statements mechanically, then refined with LLM to 9 statements, 38 oracle runs, 20 LLM calls (0 accepted)
-- Postgres runs every statement cleanly
-- Run twice in a row: the difference shows up in the second run

DROP SCHEMA IF EXISTS corp CASCADE;

CREATE SCHEMA corp;

CREATE TABLE corp.audit_log (
    audit_id SERIAL,
    table_name VARCHAR(100) NOT NULL
);

CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- Section 6: Schema level grants
GRANT USAGE ON SCHEMA corp TO app_admin, app_writer, app_readonly, app_auditor;

GRANT INSERT ON corp.audit_log TO app_admin;
