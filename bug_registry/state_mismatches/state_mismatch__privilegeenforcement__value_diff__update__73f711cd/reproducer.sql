-- Reproducer for state_mismatch__privilegeenforcement__value_diff__update__73f711cd
-- Signature: STATE_MISMATCH|privilegeEnforcement|VALUE_DIFF|update
-- Reduced from V20260701_104315__.sql: 23 -> 5 statements, 106 oracle runs
-- Postgres runs every statement cleanly

CREATE ROLE ingestion_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA ingestion;

CREATE TABLE ingestion.jobs (
    scheduled_at TIMESTAMPTZ,
    status TEXT CHECK (status IN ('pending','running','failed','completed'))
);

GRANT USAGE ON SCHEMA ingestion TO ingestion_service;

GRANT INSERT, UPDATE ON ingestion.jobs TO ingestion_service;
