DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS notification_deliveries;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS task_tags;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE application_users (
    user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(120) NOT NULL UNIQUE,
    email VARCHAR(320) NOT NULL UNIQUE,
    password_digest TEXT NOT NULL,
    display_name VARCHAR(240) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE,
    given_name VARCHAR(160) NOT NULL,
    family_name VARCHAR(160) NOT NULL,
    biography TEXT,
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    locale_name VARCHAR(32) NOT NULL DEFAULT 'en-US',
    preferences JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT user_profiles_user_fk
        FOREIGN KEY (user_id)
        REFERENCES application_users (user_id)
        ON DELETE CASCADE
);

CREATE TABLE projects (
    project_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    owner_user_id BIGINT NOT NULL,
    project_key VARCHAR(32) NOT NULL UNIQUE,
    project_name VARCHAR(240) NOT NULL,
    project_description TEXT,
    lifecycle_status VARCHAR(40) NOT NULL DEFAULT 'active',
    priority_level INTEGER NOT NULL DEFAULT 3,
    budget_amount NUMERIC(18, 2) NOT NULL DEFAULT 0.00,
    metadata JSONB NOT NULL DEFAULT '{}'::jsonb,
    starts_on DATE,
    ends_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_owner_fk
        FOREIGN KEY (owner_user_id)
        REFERENCES application_users (user_id)
        ON DELETE RESTRICT,
    CONSTRAINT projects_dates_valid
        CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on),
    CONSTRAINT projects_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT projects_budget_valid
        CHECK (budget_amount >= 0)
);

CREATE TABLE project_members (
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    membership_role VARCHAR(60) NOT NULL DEFAULT 'member',
    invited_by_user_id BIGINT,
    joined_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (project_id, user_id),
    CONSTRAINT project_members_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_user_fk
        FOREIGN KEY (user_id)
        REFERENCES application_users (user_id)
        ON DELETE CASCADE,
    CONSTRAINT project_members_inviter_fk
        FOREIGN KEY (invited_by_user_id)
        REFERENCES application_users (user_id)
        ON DELETE SET NULL
);

CREATE TABLE tags (
    tag_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    tag_name VARCHAR(100) NOT NULL UNIQUE,
    normalized_name VARCHAR(100) NOT NULL UNIQUE,
    tag_description TEXT,
    color_code VARCHAR(20),
    created_by_user_id BIGINT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tags_creator_fk
        FOREIGN KEY (created_by_user_id)
        REFERENCES application_users (user_id)
        ON DELETE SET NULL
);

CREATE TABLE tasks (
    task_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    project_id BIGINT NOT NULL,
    assigned_user_id BIGINT,
    created_by_user_id BIGINT NOT NULL,
    parent_task_id BIGINT,
    task_key VARCHAR(64) NOT NULL UNIQUE,
    title VARCHAR(300) NOT NULL,
    task_description TEXT,
    status_code VARCHAR(40) NOT NULL DEFAULT 'pending',
    priority_level INTEGER NOT NULL DEFAULT 3,
    estimated_minutes INTEGER,
    actual_minutes INTEGER,
    due_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    attributes JSONB NOT NULL DEFAULT '{}'::jsonb,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assigned_user_id)
        REFERENCES application_users (user_id)
        ON DELETE SET NULL,
    CONSTRAINT tasks_creator_fk
        FOREIGN KEY (created_by_user_id)
        REFERENCES application_users (user_id)
        ON DELETE RESTRICT,
    CONSTRAINT tasks_parent_fk
        FOREIGN KEY (parent_task_id)
        REFERENCES tasks (task_id)
        ON DELETE SET NULL,
    CONSTRAINT tasks_priority_valid
        CHECK (priority_level BETWEEN 1 AND 5),
    CONSTRAINT tasks_estimate_valid
        CHECK (estimated_minutes IS NULL OR estimated_minutes >= 0),
    CONSTRAINT tasks_actual_valid
        CHECK (actual_minutes IS NULL OR actual_minutes >= 0)
);

CREATE TABLE task_tags (
    task_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    added_by_user_id BIGINT,
    added_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, tag_id),
    CONSTRAINT task_tags_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON DELETE CASCADE,
    CONSTRAINT task_tags_tag_fk
        FOREIGN KEY (tag_id)
        REFERENCES tags (tag_id)
        ON DELETE CASCADE,
    CONSTRAINT task_tags_user_fk
        FOREIGN KEY (added_by_user_id)
        REFERENCES application_users (user_id)
        ON DELETE SET NULL
);

CREATE TABLE notifications (
    notification_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recipient_user_id BIGINT NOT NULL,
    project_id BIGINT,
    task_id BIGINT,
    notification_type VARCHAR(80) NOT NULL,
    subject VARCHAR(300) NOT NULL,
    message TEXT NOT NULL,
    payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    read_at TIMESTAMPTZ,
    expires_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notifications_recipient_fk
        FOREIGN KEY (recipient_user_id)
        REFERENCES application_users (user_id)
        ON DELETE CASCADE,
    CONSTRAINT notifications_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE CASCADE,
    CONSTRAINT notifications_task_fk
        FOREIGN KEY (task_id)
        REFERENCES tasks (task_id)
        ON DELETE CASCADE
);

CREATE TABLE notification_deliveries (
    delivery_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    notification_id BIGINT NOT NULL,
    delivery_channel VARCHAR(40) NOT NULL,
    delivery_status VARCHAR(40) NOT NULL DEFAULT 'queued',
    provider_message_id VARCHAR(240),
    attempt_count INTEGER NOT NULL DEFAULT 0,
    scheduled_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    delivered_at TIMESTAMPTZ,
    failure_reason TEXT,
    CONSTRAINT notification_deliveries_notification_fk
        FOREIGN KEY (notification_id)
        REFERENCES notifications (notification_id)
        ON DELETE CASCADE,
    CONSTRAINT notification_deliveries_attempts_valid
        CHECK (attempt_count >= 0)
);

CREATE TABLE audit_events (
    audit_event_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    actor_user_id BIGINT,
    project_id BIGINT,
    entity_type VARCHAR(100) NOT NULL,
    entity_id BIGINT,
    action_name VARCHAR(100) NOT NULL,
    request_id UUID,
    source_ip_address VARCHAR(64),
    event_payload JSONB NOT NULL DEFAULT '{}'::jsonb,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES application_users (user_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
        ON DELETE SET NULL
);

CREATE INDEX application_users_active_idx
    ON application_users (is_active, username);

CREATE INDEX user_profiles_locale_idx
    ON user_profiles (locale_name, timezone_name);

CREATE INDEX projects_owner_status_idx
    ON projects (owner_user_id, lifecycle_status, priority_level);

CREATE INDEX project_members_user_active_idx
    ON project_members (user_id, is_active);

CREATE INDEX tasks_project_status_priority_idx
    ON tasks (project_id, status_code, priority_level, due_at);

CREATE INDEX tasks_assigned_status_idx
    ON tasks (assigned_user_id, status_code, due_at);

CREATE INDEX task_tags_tag_idx
    ON task_tags (tag_id, task_id);

CREATE INDEX notifications_recipient_unread_idx
    ON notifications (recipient_user_id, read_at, created_at);

CREATE INDEX notification_deliveries_status_schedule_idx
    ON notification_deliveries (delivery_status, scheduled_at);

CREATE INDEX audit_events_project_time_idx
    ON audit_events (project_id, occurred_at DESC);

REVOKE ALL ON TABLE application_users FROM PUBLIC;
REVOKE ALL ON TABLE user_profiles FROM PUBLIC;
REVOKE ALL ON TABLE projects FROM PUBLIC;
REVOKE ALL ON TABLE project_members FROM PUBLIC;
REVOKE ALL ON TABLE tags FROM PUBLIC;
REVOKE ALL ON TABLE tasks FROM PUBLIC;
REVOKE ALL ON TABLE task_tags FROM PUBLIC;
REVOKE ALL ON TABLE notifications FROM PUBLIC;
REVOKE ALL ON TABLE notification_deliveries FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON TABLE
    application_users,
    user_profiles,
    projects,
    project_members,
    tags,
    tasks,
    task_tags,
    notifications,
    notification_deliveries,
    audit_events
TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE
    application_users,
    user_profiles,
    projects,
    project_members,
    tags,
    tasks,
    task_tags,
    notifications,
    notification_deliveries,
    audit_events
TO app_writer;

GRANT ALL PRIVILEGES ON TABLE
    application_users,
    user_profiles,
    projects,
    project_members,
    tags,
    tasks,
    task_tags,
    notifications,
    notification_deliveries,
    audit_events
TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE
    application_users_user_id_seq,
    user_profiles_profile_id_seq,
    projects_project_id_seq,
    tags_tag_id_seq,
    tasks_task_id_seq,
    notifications_notification_id_seq,
    notification_deliveries_delivery_id_seq,
    audit_events_audit_event_id_seq
TO app_writer;

GRANT ALL PRIVILEGES ON SEQUENCE
    application_users_user_id_seq,
    user_profiles_profile_id_seq,
    projects_project_id_seq,
    tags_tag_id_seq,
    tasks_task_id_seq,
    notifications_notification_id_seq,
    notification_deliveries_delivery_id_seq,
    audit_events_audit_event_id_seq
TO app_admin;

GRANT app_readonly TO app_writer;
GRANT app_readonly TO app_admin;
GRANT app_writer TO app_admin;

ALTER TABLE application_users ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE project_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE tasks ENABLE ROW LEVEL SECURITY;
ALTER TABLE task_tags ENABLE ROW LEVEL SECURITY;
ALTER TABLE notifications ENABLE ROW LEVEL SECURITY;
ALTER TABLE notification_deliveries ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_events ENABLE ROW LEVEL SECURITY;

COMMENT ON TABLE application_users IS 'Application identities and account lifecycle metadata';
COMMENT ON TABLE user_profiles IS 'Extended profile information associated with application identities';
COMMENT ON TABLE projects IS 'Collaborative projects with ownership, scheduling, and financial metadata';
COMMENT ON TABLE project_members IS 'User membership assignments for collaborative projects';
COMMENT ON TABLE tags IS 'Reusable labels assigned to project tasks';
COMMENT ON TABLE tasks IS 'Hierarchical work items belonging to projects';
COMMENT ON TABLE task_tags IS 'Many-to-many relationship between tasks and reusable tags';
COMMENT ON TABLE notifications IS 'User-facing events generated by application workflows';
COMMENT ON TABLE notification_deliveries IS 'Delivery attempts and provider responses for notifications';
COMMENT ON TABLE audit_events IS 'Immutable-style application activity records';