DROP VIEW IF EXISTS audit_events;
DROP VIEW IF EXISTS project_memberships;
DROP VIEW IF EXISTS project_tasks;
DROP VIEW IF EXISTS projects;
DROP VIEW IF EXISTS organizations;
DROP VIEW IF EXISTS application_users;
DROP VIEW IF EXISTS user_profiles;
DROP VIEW IF EXISTS api_tokens;
DROP VIEW IF EXISTS task_comments;
DROP VIEW IF EXISTS task_labels;
DROP VIEW IF EXISTS labels;
DROP VIEW IF EXISTS notifications;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_labels;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS api_tokens;
DROP TABLE IF EXISTS labels;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_service;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_service
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE application_users (
    user_id bigint PRIMARY KEY,
    username varchar(150) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    password_digest text NOT NULL,
    display_name varchar(200) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    last_login_at timestamptz,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE user_profiles (
    profile_id bigserial PRIMARY KEY,
    user_id bigint NOT NULL REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    biography text,
    timezone_name varchar(100) NOT NULL DEFAULT 'UTC',
    locale_name varchar(20) NOT NULL DEFAULT 'en_US',
    avatar_url text,
    preferences json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (user_id)
);

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_key varchar(100) NOT NULL UNIQUE,
    organization_name varchar(250) NOT NULL,
    legal_name varchar(300),
    billing_email varchar(320),
    website_url text,
    settings json,
    is_active boolean NOT NULL DEFAULT true,
    created_by bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    project_key varchar(80) NOT NULL,
    project_name varchar(250) NOT NULL,
    project_description text,
    project_status varchar(40) NOT NULL DEFAULT 'planned',
    start_date date,
    target_date date,
    archived_at timestamptz,
    created_by bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (organization_id, project_key)
);

CREATE TABLE project_memberships (
    membership_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(project_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    user_id bigint NOT NULL REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    membership_role varchar(60) NOT NULL DEFAULT 'member',
    access_level varchar(40) NOT NULL DEFAULT 'standard',
    invited_by bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    joined_at timestamptz NOT NULL DEFAULT now(),
    suspended_at timestamptz,
    UNIQUE (project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL REFERENCES projects(project_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    parent_task_id bigint REFERENCES project_tasks(task_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    assigned_user_id bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    task_key varchar(100) NOT NULL,
    task_title varchar(500) NOT NULL,
    task_description text,
    task_status varchar(40) NOT NULL DEFAULT 'open',
    priority smallint NOT NULL DEFAULT 3,
    estimated_minutes integer,
    actual_minutes integer,
    due_at timestamptz,
    completed_at timestamptz,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (project_id, task_key)
);

CREATE TABLE task_dependencies (
    dependency_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES project_tasks(task_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    depends_on_task_id bigint NOT NULL REFERENCES project_tasks(task_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    dependency_type varchar(40) NOT NULL DEFAULT 'blocks',
    created_by bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (task_id, depends_on_task_id)
);

CREATE TABLE task_comments (
    comment_id bigserial PRIMARY KEY,
    task_id bigint NOT NULL REFERENCES project_tasks(task_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    author_user_id bigint NOT NULL REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    parent_comment_id bigint REFERENCES task_comments(comment_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    comment_body text NOT NULL,
    edited_at timestamptz,
    removed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE labels (
    label_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL REFERENCES organizations(organization_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    label_name varchar(120) NOT NULL,
    label_color varchar(20) NOT NULL DEFAULT '#64748B',
    label_description text,
    created_by bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (organization_id, label_name)
);

CREATE TABLE task_labels (
    task_id bigint NOT NULL REFERENCES project_tasks(task_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    label_id bigint NOT NULL REFERENCES labels(label_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    assigned_by bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (task_id, label_id)
);

CREATE TABLE api_tokens (
    token_id bigserial PRIMARY KEY,
    user_id bigint NOT NULL REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    token_name varchar(150) NOT NULL,
    token_digest text NOT NULL UNIQUE,
    token_scopes text[] NOT NULL DEFAULT ARRAY[]::text[],
    expires_at timestamptz,
    last_used_at timestamptz,
    revoked_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    UNIQUE (user_id, token_name)
);

CREATE TABLE notifications (
    notification_id bigserial PRIMARY KEY,
    recipient_user_id bigint NOT NULL REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    actor_user_id bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    notification_type varchar(80) NOT NULL,
    notification_title varchar(300) NOT NULL,
    notification_body text,
    resource_type varchar(80),
    resource_id bigint,
    is_read boolean NOT NULL DEFAULT false,
    read_at timestamptz,
    payload json,
    created_at timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint REFERENCES organizations(organization_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    actor_user_id bigint REFERENCES application_users(user_id) ON UPDATE CASCADE ON DELETE RESTRICT,
    event_name varchar(150) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    request_id varchar(150),
    source_ip varchar(80),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX application_users_active_idx
    ON application_users (is_active, updated_at);

CREATE INDEX organizations_active_idx
    ON organizations (is_active, organization_name);

CREATE INDEX projects_organization_status_idx
    ON projects (organization_id, project_status, updated_at);

CREATE INDEX project_memberships_user_idx
    ON project_memberships (user_id, project_id);

CREATE INDEX project_tasks_project_status_idx
    ON project_tasks (project_id, task_status, priority, due_at);

CREATE INDEX project_tasks_assignee_idx
    ON project_tasks (assigned_user_id, task_status, due_at);

CREATE INDEX task_dependencies_blocking_idx
    ON task_dependencies (depends_on_task_id, task_id);

CREATE INDEX task_comments_task_created_idx
    ON task_comments (task_id, created_at);

CREATE INDEX labels_organization_name_idx
    ON labels (organization_id, label_name);

CREATE INDEX api_tokens_user_active_idx
    ON api_tokens (user_id, revoked_at, expires_at);

CREATE INDEX notifications_recipient_unread_idx
    ON notifications (recipient_user_id, is_read, created_at);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_type, entity_id, occurred_at);

CREATE INDEX audit_events_organization_time_idx
    ON audit_events (organization_id, occurred_at);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_service;

GRANT SELECT ON application_users TO app_readonly;
GRANT SELECT ON user_profiles TO app_readonly;
GRANT SELECT ON organizations TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_memberships TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;
GRANT SELECT ON task_dependencies TO app_readonly;
GRANT SELECT ON task_comments TO app_readonly;
GRANT SELECT ON labels TO app_readonly;
GRANT SELECT ON task_labels TO app_readonly;
GRANT SELECT ON notifications TO app_readonly;
GRANT SELECT ON audit_events TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON application_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_writer;
GRANT SELECT, INSERT, UPDATE ON organizations TO app_writer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_dependencies TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON labels TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_labels TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON notifications TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE ON application_users TO app_service;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_service;
GRANT SELECT, INSERT, UPDATE ON organizations TO app_service;
GRANT SELECT, INSERT, UPDATE ON projects TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_dependencies TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON labels TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_labels TO app_service;
GRANT SELECT, INSERT, UPDATE, DELETE ON notifications TO app_service;
GRANT SELECT, INSERT ON audit_events TO app_service;

GRANT USAGE, SELECT ON SEQUENCE user_profiles_profile_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE project_memberships_membership_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE task_dependencies_dependency_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE labels_label_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE api_tokens_token_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE notifications_notification_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE user_profiles_profile_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE organizations_organization_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE project_memberships_membership_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE task_dependencies_dependency_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE labels_label_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE api_tokens_token_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE notifications_notification_id_seq TO app_service;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_service;

REVOKE ALL ON api_tokens FROM app_readonly;
REVOKE ALL ON api_tokens FROM app_writer;
GRANT SELECT, INSERT, UPDATE ON api_tokens TO app_service;
GRANT USAGE, SELECT ON SEQUENCE api_tokens_token_id_seq TO app_service;