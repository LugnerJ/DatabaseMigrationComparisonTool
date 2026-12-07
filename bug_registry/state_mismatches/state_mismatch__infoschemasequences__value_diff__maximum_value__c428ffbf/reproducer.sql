-- Reproducer for state_mismatch__infoschemasequences__value_diff__maximum_value__c428ffbf
-- Signature: STATE_MISMATCH|infoSchemaSequences|VALUE_DIFF|maximum_value
-- Reduced from V20260625_120248__.sql: 11 -> 2 statements, 44 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA app;

CREATE TABLE app.tasks (
    id BIGSERIAL
);
