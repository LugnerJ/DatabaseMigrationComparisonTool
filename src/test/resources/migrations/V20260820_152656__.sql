DROP VIEW IF EXISTS project_activity_summary;
DROP VIEW IF EXISTS task_workload_report;
DROP FUNCTION IF EXISTS calculate_task_priority(integer, integer, timestamptz);
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS tenants;
DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_service;

CREATE ROLE migration_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenants (
    tenant_id bigserial PRIMARY KEY,
    tenant_key uuid NOT NULL DEFAULT (md5(random()::text || clock_timestamp()::text)::uuid),
    tenant_name text NOT NULL,
    legal_name text,
    billing_email text,
    support_email text,
    region_code varchar(16) NOT NULL DEFAULT 'global',
    plan_code varchar(32) NOT NULL DEFAULT 'standard',
    is_active boolean NOT NULL DEFAULT true,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tenants_name_length
        CHECK (length(btrim(tenant_name)) BETWEEN 2 AND 200),
    CONSTRAINT tenants_plan_code_valid
        CHECK (plan_code IN ('trial', 'standard', 'enterprise')),
    CONSTRAINT tenants_region_code_valid
        CHECK (region_code ~ '^[a-zA-Z0-9_-]+$')
);

CREATE TABLE application_users (
    user_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants(tenant_id),
    user_key uuid NOT NULL DEFAULT (md5(random()::text || clock_timestamp()::text)::uuid),
    external_reference varchar(160),
    email text NOT NULL,
    display_name text NOT NULL,
    given_name text,
    family_name text,
    user_status varchar(24) NOT NULL DEFAULT 'active',
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    locale_name varchar(24) NOT NULL DEFAULT 'en-US',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT application_users_status_valid
        CHECK (user_status IN ('invited', 'active', 'suspended', 'disabled')),
    CONSTRAINT application_users_display_name_valid
        CHECK (length(btrim(display_name)) >= 1),
    CONSTRAINT application_users_email_valid
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenants(tenant_id),
    project_key varchar(40) NOT NULL,
    project_name text NOT NULL,
    project_description text,
    project_status varchar(24) NOT NULL DEFAULT 'planning',
    owner_user_id bigint REFERENCES application_users(user_id),
    budget_amount numeric(18,2),
    budget_currency char(3) NOT NULL DEFAULT 'USD',
    start_date date,
    target_date date,
    archived_at timestamptz,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT projects_status_valid
        CHECK (project_status IN ('planning', 'active', 'paused', 'completed', 'archived')),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount IS NULL OR budget_amount >= 0),
    CONSTRAINT projects_date_order_valid
        CHECK (target_date IS NULL OR start_date IS NULL OR target_date >= start_date)
);

CREATE TABLE tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(project_id),
    tenant_id bigint NOT NULL REFERENCES tenants(tenant_id),
    parent_task_id bigint REFERENCES tasks(task_id),
    assigned_user_id bigint REFERENCES application_users(user_id),
    created_by_user_id bigint REFERENCES application_users(user_id),
    task_key varchar(48) NOT NULL,
    title text NOT NULL,
    task_description text,
    task_status varchar(24) NOT NULL DEFAULT 'open',
    priority_level smallint NOT NULL DEFAULT 3,
    estimated_minutes integer,
    actual_minutes integer,
    due_at timestamptz,
    started_at timestamptz,
    completed_at timestamptz,
    labels text[] NOT NULL DEFAULT ARRAY[]::text[],
    custom_fields jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tasks_status_valid
        CHECK (task_status IN ('open', 'in_progress', 'blocked', 'done', 'cancelled')),
    CONSTRAINT tasks_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimated_minutes_valid
        CHECK (estimated_minutes IS NULL OR estimated_minutes >= 0),
    CONSTRAINT tasks_actual_minutes_valid
        CHECK (actual_minutes IS NULL OR actual_minutes >= 0),
    CONSTRAINT tasks_title_valid
        CHECK (length(btrim(title)) BETWEEN 1 AND 500)
);

CREATE TABLE task_comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES tasks(task_id),
    tenant_id bigint NOT NULL REFERENCES tenants(tenant_id),
    author_user_id bigint REFERENCES application_users(user_id),
    comment_body text NOT NULL,
    visibility varchar(24) NOT NULL DEFAULT 'internal',
    edited_at timestamptz,
    deleted_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT task_comments_visibility_valid
        CHECK (visibility IN ('internal', 'customer', 'system')),
    CONSTRAINT task_comments_body_valid
        CHECK (length(btrim(comment_body)) BETWEEN 1 AND 10000)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    tenant_id bigint REFERENCES tenants(tenant_id),
    actor_user_id bigint REFERENCES application_users(user_id),
    event_key varchar(120) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    request_id uuid,
    event_time timestamptz NOT NULL DEFAULT now(),
    source_ip_text varchar(64),
    user_agent text,
    before_state jsonb,
    after_state jsonb,
    event_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    CONSTRAINT audit_events_event_key_valid
        CHECK (length(btrim(event_key)) >= 3),
    CONSTRAINT audit_events_entity_type_valid
        CHECK (length(btrim(entity_type)) >= 1)
);

CREATE UNIQUE INDEX tenants_tenant_key_uidx
    ON tenants (tenant_key);

CREATE UNIQUE INDEX tenants_tenant_name_uidx
    ON tenants (lower(tenant_name));

CREATE UNIQUE INDEX application_users_tenant_email_uidx
    ON application_users (tenant_id, lower(email));

CREATE UNIQUE INDEX application_users_user_key_uidx
    ON application_users (user_key);

CREATE UNIQUE INDEX projects_tenant_project_key_uidx
    ON projects (tenant_id, lower(project_key));

CREATE INDEX projects_tenant_status_idx
    ON projects (tenant_id, project_status, updated_at DESC);

CREATE INDEX projects_owner_idx
    ON projects (owner_user_id)
    WHERE owner_user_id IS NOT NULL;

CREATE UNIQUE INDEX tasks_project_task_key_uidx
    ON tasks (project_id, lower(task_key));

CREATE INDEX tasks_tenant_status_priority_idx
    ON tasks (tenant_id, task_status, priority_level, due_at);

CREATE INDEX tasks_assigned_user_idx
    ON tasks (assigned_user_id, task_status, due_at)
    WHERE assigned_user_id IS NOT NULL;

CREATE INDEX tasks_parent_task_idx
    ON tasks (parent_task_id)
    WHERE parent_task_id IS NOT NULL;

CREATE INDEX tasks_custom_fields_gin_idx
    ON tasks USING gin (custom_fields);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at DESC);

CREATE INDEX audit_events_tenant_time_idx
    ON audit_events (tenant_id, event_time DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_id, event_time DESC);

CREATE INDEX audit_events_metadata_gin_idx
    ON audit_events USING gin (event_metadata);

CREATE FUNCTION calculate_task_priority(
    p_priority_level integer,
    p_estimated_minutes integer,
    p_due_at timestamptz
)
RETURNS numeric
LANGUAGE sql
STABLE
AS $function$
    SELECT round(
        (
            greatest(1, least(5, coalesce(p_priority_level, 3)))::numeric * 20
            + CASE
                WHEN p_due_at IS NULL THEN 0
                WHEN p_due_at <= now() THEN 50
                WHEN p_due_at <= now() + interval '24 hours' THEN 35
                WHEN p_due_at <= now() + interval '72 hours' THEN 20
                ELSE 5
              END
            + CASE
                WHEN coalesce(p_estimated_minutes, 0) >= 1440 THEN 10
                WHEN coalesce(p_estimated_minutes, 0) >= 480 THEN 7
                WHEN coalesce(p_estimated_minutes, 0) >= 120 THEN 4
                ELSE 1
              END
        ) / 10,
        2
    );
$function$;

CREATE VIEW task_workload_report AS
SELECT
    t.tenant_id,
    t.project_id,
    p.project_key,
    p.project_name,
    t.assigned_user_id,
    u.email AS assigned_user_email,
    u.display_name AS assigned_user_name,
    count(*) FILTER (
        WHERE t.task_status IN ('open', 'in_progress', 'blocked')
    ) AS active_task_count,
    count(*) FILTER (
        WHERE t.task_status = 'done'
    ) AS completed_task_count,
    coalesce(
        sum(t.estimated_minutes) FILTER (
            WHERE t.task_status IN ('open', 'in_progress', 'blocked')
        ),
        0
    ) AS active_estimated_minutes,
    coalesce(
        sum(t.actual_minutes) FILTER (
            WHERE t.task_status = 'done'
        ),
        0
    ) AS completed_actual_minutes,
    min(t.due_at) FILTER (
        WHERE t.task_status IN ('open', 'in_progress', 'blocked')
    ) AS nearest_due_at,
    round(
        avg(
            calculate_task_priority(
                t.priority_level,
                t.estimated_minutes,
                t.due_at
            )
        ),
        2
    ) AS average_priority_score
FROM tasks AS t
JOIN projects AS p
    ON p.project_id = t.project_id
LEFT JOIN application_users AS u
    ON u.user_id = t.assigned_user_id
GROUP BY
    t.tenant_id,
    t.project_id,
    p.project_key,
    p.project_name,
    t.assigned_user_id,
    u.email,
    u.display_name;

CREATE VIEW project_activity_summary AS
SELECT
    p.tenant_id,
    p.project_id,
    p.project_key,
    p.project_name,
    p.project_status,
    count(DISTINCT t.task_id) AS total_tasks,
    count(DISTINCT t.task_id) FILTER (
        WHERE t.task_status = 'done'
    ) AS completed_tasks,
    count(DISTINCT c.comment_id) AS total_comments,
    count(DISTINCT a.audit_event_id) AS total_audit_events,
    max(
        greatest(
            coalesce(t.updated_at, p.updated_at),
            coalesce(c.created_at, p.updated_at),
            coalesce(a.event_time, p.updated_at)
        )
    ) AS last_activity_at,
    coalesce(sum(t.estimated_minutes), 0) AS total_estimated_minutes,
    coalesce(sum(t.actual_minutes), 0) AS total_actual_minutes
FROM projects AS p
LEFT JOIN tasks AS t
    ON t.project_id = p.project_id
LEFT JOIN task_comments AS c
    ON c.task_id = t.task_id
   AND c.deleted_at IS NULL
LEFT JOIN audit_events AS a
    ON a.entity_type = 'project'
   AND a.entity_id = p.project_id
GROUP BY
    p.tenant_id,
    p.project_id,
    p.project_key,
    p.project_name,
    p.project_status;

REVOKE ALL ON TABLE tenants FROM PUBLIC;
REVOKE ALL ON TABLE application_users FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE tasks FROM PUBLIC;
REVOKE ALL ON TABLE task_comments FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;
REVOKE ALL ON TABLE task_workload_report FROM PUBLIC;
REVOKE ALL ON TABLE project_activity_summary FROM PUBLIC;

GRANT SELECT ON TABLE tenants TO migration_readonly;
GRANT SELECT ON TABLE application_users TO migration_readonly;
GRANT SELECT ON TABLE projects TO migration_readonly;
GRANT SELECT ON TABLE tasks TO migration_readonly;
GRANT SELECT ON TABLE task_comments TO migration_readonly;
GRANT SELECT ON TABLE audit_events TO migration_readonly;
GRANT SELECT ON TABLE task_workload_report TO migration_readonly;
GRANT SELECT ON TABLE project_activity_summary TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE tenants TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE application_users TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO migration_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO migration_writer;
GRANT SELECT ON TABLE task_workload_report TO migration_writer;
GRANT SELECT ON TABLE project_activity_summary TO migration_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;

GRANT EXECUTE
    ON FUNCTION calculate_task_priority(integer, integer, timestamptz)
    TO migration_readonly;

GRANT EXECUTE
    ON FUNCTION calculate_task_priority(integer, integer, timestamptz)
    TO migration_writer;

GRANT SELECT ON TABLE tenants TO migration_service;
GRANT SELECT, INSERT, UPDATE ON TABLE application_users TO migration_service;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO migration_service;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO migration_service;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO migration_service;
GRANT SELECT, INSERT ON TABLE audit_events TO migration_service;
GRANT SELECT ON TABLE task_workload_report TO migration_service;
GRANT SELECT ON TABLE project_activity_summary TO migration_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_service;

GRANT EXECUTE
    ON FUNCTION calculate_task_priority(integer, integer, timestamptz)
    TO migration_service;

COMMENT ON TABLE tenants
    IS 'Top-level customer organizations and tenant configuration.';

COMMENT ON TABLE application_users
    IS 'Application identities associated with a tenant.';

COMMENT ON TABLE projects
    IS 'Tenant-scoped project planning and delivery records.';

COMMENT ON TABLE tasks
    IS 'Hierarchical project work items with assignments and scheduling.';

COMMENT ON TABLE task_comments
    IS 'Threaded communication associated with individual tasks.';

COMMENT ON TABLE audit_events
    IS 'Append-only application activity and change history.';

COMMENT ON VIEW task_workload_report
    IS 'Aggregated workload, priority, and delivery metrics by project and assignee.';

COMMENT ON VIEW project_activity_summary
    IS 'Aggregated project-level task, comment, and audit activity metrics.';