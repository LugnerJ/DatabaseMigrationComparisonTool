-- Reproducer for state_mismatch__infoschemaviews__value_diff__is_insertable_into__297af90b
-- Signature: STATE_MISMATCH|infoSchemaViews|VALUE_DIFF|is_insertable_into
-- Reduced from V20260625_120248__.sql: 11 -> 4 statements, 127 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA app;

CREATE TYPE app.task_status AS ENUM ('todo','in_progress','done');

CREATE TABLE app.tasks (
    id BIGSERIAL,
    project_id INTEGER,
    assigned_to INTEGER,
    title VARCHAR(200),
    status app.task_status,
    due_date DATE
);

CREATE VIEW app.active_tasks AS SELECT id, project_id, title, status, due_date, assigned_to FROM app.tasks WHERE status <> 'done';
