-- Reproducer for cedar_failure__0a000__insert__user_provided_literals_are_not_yet_suppo__bdfd3055
-- Signature: CEDAR_FAILURE|0A000|INSERT|User provided literals are not yet supported: YYYY-MM-DD*error*"?"HH24:MI:SSOF
-- Reduced from V20260702_153708__.sql: 63 -> 6 statements, 438 oracle runs
-- Postgres runs every statement cleanly

CREATE SCHEMA app_core;

CREATE TABLE app_core.app_user (
    user_id BIGSERIAL,
    username VARCHAR(80)
);

CREATE TABLE app_core.project (
    project_id BIGSERIAL,
    tenant_id BIGINT,
    project_key VARCHAR(30)
);

CREATE TABLE app_core.task (
    task_id BIGSERIAL,
    project_id BIGINT,
    reporter_user_id BIGINT,
    title VARCHAR(300),
    priority SMALLINT,
    status VARCHAR(30),
    estimated_minutes INTEGER,
    logged_minutes INTEGER,
    due_at TIMESTAMPTZ
);

CREATE TABLE app_core.audit_log (
    tenant_id BIGINT,
    actor_user_id BIGINT,
    entity_name VARCHAR(100),
    entity_pk VARCHAR(120),
    action_name VARCHAR(80),
    change_summary TEXT,
    metadata_text TEXT
);

INSERT INTO app_core.audit_log (
    tenant_id,
    actor_user_id,
    entity_name,
    entity_pk,
    action_name,
    change_summary,
    metadata_text
)
SELECT
    pr.tenant_id,
    au.user_id,
    'task',
    t.task_id::TEXT,
    'create',
    'Task creation event: title="' || t.title || '"; status="' || t.status || '"; priority=' || t.priority::TEXT || '; estimate=' || t.estimated_minutes::TEXT || ' minutes; due=' || COALESCE(TO_CHAR(t.due_at, 'YYYY-MM-DD"T"HH24:MI:SSOF'), 'none'),
    'actor=' || au.username || ';project=' || pr.project_key || ';classification=' ||
    CASE
        WHEN t.priority <= 1 AND t.estimated_minutes >= 600 THEN 'critical_and_large'
        WHEN t.priority <= 2 AND t.estimated_minutes >= 300 THEN 'high_or_medium_large'
        WHEN t.priority >= 4 THEN 'low_priority'
        ELSE 'normal'
    END ||
    ';workload_bucket=' ||
    CASE
        WHEN t.logged_minutes = 0 THEN 'not_started'
        WHEN t.logged_minutes < t.estimated_minutes / 2 THEN 'early_progress'
        WHEN t.logged_minutes < t.estimated_minutes THEN 'mid_progress'
        ELSE 'near_or_over_estimate'
    END
FROM app_core.task t
JOIN app_core.project pr
ON pr.project_id = t.project_id
JOIN app_core.app_user au
ON au.user_id = t.reporter_user_id;
