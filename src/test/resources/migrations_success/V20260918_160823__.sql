DROP INDEX IF EXISTS idx_audit_events_actor_created;
DROP INDEX IF EXISTS idx_audit_events_resource;
DROP INDEX IF EXISTS idx_tasks_assignee_status;
DROP INDEX IF EXISTS idx_tasks_project_due;
DROP INDEX IF EXISTS idx_project_membership_user;
DROP INDEX IF EXISTS idx_project_membership_project;
DROP INDEX IF EXISTS idx_projects_owner_status;
DROP INDEX IF EXISTS idx_users_email;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS organizations;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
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

CREATE TABLE organizations (
    organization_id bigserial PRIMARY KEY,
    organization_name varchar(200) NOT NULL,
    organization_slug varchar(120) NOT NULL UNIQUE,
    billing_email varchar(320),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    metadata json
);

CREATE TABLE application_users (
    user_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    external_identifier varchar(200),
    email varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    password_changed_at timestamp with time zone,
    last_login_at timestamp with time zone,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_users_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT application_users_email_unique
        UNIQUE (organization_id, email)
);

CREATE TABLE projects (
    project_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    owner_user_id bigint NOT NULL,
    project_name varchar(200) NOT NULL,
    project_key varchar(40) NOT NULL,
    project_description text,
    project_status varchar(40) NOT NULL DEFAULT 'active',
    priority_level integer NOT NULL DEFAULT 0,
    started_at timestamp with time zone,
    completed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT projects_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT projects_owner_fk
        FOREIGN KEY (owner_user_id)
        REFERENCES application_users (user_id),
    CONSTRAINT projects_key_unique
        UNIQUE (organization_id, project_key)
);

CREATE TABLE project_memberships (
    membership_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL,
    user_id bigint NOT NULL,
    membership_role varchar(50) NOT NULL DEFAULT 'member',
    joined_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    invited_by_user_id bigint,
    is_active boolean NOT NULL DEFAULT true,
    CONSTRAINT project_memberships_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT project_memberships_user_fk
        FOREIGN KEY (user_id)
        REFERENCES application_users (user_id),
    CONSTRAINT project_memberships_invited_by_fk
        FOREIGN KEY (invited_by_user_id)
        REFERENCES application_users (user_id),
    CONSTRAINT project_memberships_unique
        UNIQUE (project_id, user_id)
);

CREATE TABLE tasks (
    task_id bigserial PRIMARY KEY,
    project_id bigint NOT NULL,
    assignee_user_id bigint,
    created_by_user_id bigint NOT NULL,
    task_title varchar(300) NOT NULL,
    task_description text,
    task_status varchar(40) NOT NULL DEFAULT 'open',
    priority_level integer NOT NULL DEFAULT 0,
    due_at timestamp with time zone,
    started_at timestamp with time zone,
    completed_at timestamp with time zone,
    estimated_minutes integer,
    actual_minutes integer,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tasks_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id),
    CONSTRAINT tasks_assignee_fk
        FOREIGN KEY (assignee_user_id)
        REFERENCES application_users (user_id),
    CONSTRAINT tasks_creator_fk
        FOREIGN KEY (created_by_user_id)
        REFERENCES application_users (user_id)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    organization_id bigint NOT NULL,
    actor_user_id bigint,
    project_id bigint,
    resource_type varchar(100) NOT NULL,
    resource_identifier varchar(200) NOT NULL,
    event_action varchar(100) NOT NULL,
    event_summary text NOT NULL,
    event_payload json,
    request_identifier varchar(200),
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_organization_fk
        FOREIGN KEY (organization_id)
        REFERENCES organizations (organization_id),
    CONSTRAINT audit_events_actor_fk
        FOREIGN KEY (actor_user_id)
        REFERENCES application_users (user_id),
    CONSTRAINT audit_events_project_fk
        FOREIGN KEY (project_id)
        REFERENCES projects (project_id)
);

CREATE INDEX idx_users_email
    ON application_users (email);

CREATE INDEX idx_projects_owner_status
    ON projects (owner_user_id, project_status, updated_at DESC);

CREATE INDEX idx_project_membership_project
    ON project_memberships (project_id, is_active);

CREATE INDEX idx_project_membership_user
    ON project_memberships (user_id, is_active);

CREATE INDEX idx_tasks_project_due
    ON tasks (project_id, task_status, due_at);

CREATE INDEX idx_tasks_assignee_status
    ON tasks (assignee_user_id, task_status, updated_at DESC);

CREATE INDEX idx_audit_events_resource
    ON audit_events (resource_type, resource_identifier, occurred_at DESC);

CREATE INDEX idx_audit_events_actor_created
    ON audit_events (actor_user_id, occurred_at DESC);

REVOKE ALL PRIVILEGES ON TABLE organizations FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE application_users FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE project_memberships FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

REVOKE ALL PRIVILEGES ON SEQUENCE organizations_organization_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE application_users_user_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE projects_project_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE project_memberships_membership_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE tasks_task_id_seq FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SEQUENCE audit_events_audit_event_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT
    ON TABLE organizations,
       application_users,
       projects,
       project_memberships,
       tasks,
       audit_events
    TO app_reader;

GRANT SELECT,
      INSERT,
      UPDATE
    ON TABLE organizations,
       application_users,
       projects,
       project_memberships,
       tasks,
       audit_events
    TO app_writer;

GRANT USAGE,
      SELECT
    ON SEQUENCE organizations_organization_id_seq,
       application_users_user_id_seq,
       projects_project_id_seq,
       project_memberships_membership_id_seq,
       tasks_task_id_seq,
       audit_events_audit_event_id_seq
    TO app_writer;

GRANT SELECT,
      INSERT,
      UPDATE,
      DELETE,
      TRUNCATE,
      REFERENCES,
      TRIGGER
    ON TABLE organizations,
       application_users,
       projects,
       project_memberships,
       tasks,
       audit_events
    TO app_admin;

GRANT USAGE,
      SELECT,
      UPDATE
    ON SEQUENCE organizations_organization_id_seq,
       application_users_user_id_seq,
       projects_project_id_seq,
       project_memberships_membership_id_seq,
       tasks_task_id_seq,
       audit_events_audit_event_id_seq
    TO app_admin;

GRANT SELECT
    ON TABLE audit_events
    TO app_writer;

GRANT SELECT
    ON TABLE organizations,
       application_users,
       projects,
       project_memberships,
       tasks,
       audit_events
    TO app_admin;