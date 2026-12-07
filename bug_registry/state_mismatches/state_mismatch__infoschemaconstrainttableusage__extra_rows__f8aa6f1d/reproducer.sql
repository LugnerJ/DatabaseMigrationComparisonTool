-- Reproducer for state_mismatch__infoschemaconstrainttableusage__extra_rows__f8aa6f1d
-- Signature: STATE_MISMATCH|infoSchemaConstraintTableUsage|EXTRA_ROWS|
-- Reduced from V20260625_122431__.sql: 18 -> 3 statements, 30 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA IF NOT EXISTS app;

CREATE TABLE app.users (
    id SERIAL PRIMARY KEY
);

CREATE TABLE app.profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app.users(id) ON DELETE CASCADE
);
