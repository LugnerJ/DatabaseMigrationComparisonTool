-- Reproducer for state_mismatch__infoschematableconstraints__missing_rows__895aa49f
-- Signature: STATE_MISMATCH|infoSchemaTableConstraints|MISSING_ROWS|
-- Reduced from V20260625_122431__.sql: 18 -> 3 statements, 30 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA IF NOT EXISTS app;

CREATE TABLE app.users (
    id SERIAL PRIMARY KEY
);

CREATE TABLE app.profiles (
    user_id INTEGER PRIMARY KEY REFERENCES app.users(id) ON DELETE CASCADE
);
