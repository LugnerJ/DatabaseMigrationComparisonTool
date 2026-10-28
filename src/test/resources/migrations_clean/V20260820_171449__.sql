DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

CREATE SCHEMA IF NOT EXISTS application;
GRANT USAGE ON SCHEMA application TO app_admin;
GRANT USAGE ON SCHEMA application TO app_user;
GRANT USAGE ON SCHEMA application TO app_readonly;

DROP TABLE IF EXISTS application.organizations CASCADE;
CREATE TABLE application.organizations (
    org_id BIGSERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL UNIQUE,
    org_description TEXT,
    org_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    org_updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    org_status VARCHAR(50) NOT NULL,
    org_country_code CHAR(2) NOT NULL DEFAULT 'US',
    org_timezone VARCHAR(100) NOT NULL DEFAULT 'UTC'
);

DROP TABLE IF EXISTS application.users CASCADE;
CREATE TABLE application.users (
    user_id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL REFERENCES application.organizations(org_id),
    user_email VARCHAR(255) NOT NULL UNIQUE,
    user_fullname VARCHAR(255) NOT NULL,
    user_password_hash VARCHAR(255) NOT NULL,
    user_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    user_updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    user_last_login TIMESTAMP,
    user_status VARCHAR(50) NOT NULL,
    user_role VARCHAR(50) NOT NULL
);

DROP TABLE IF EXISTS application.projects CASCADE;
CREATE TABLE application.projects (
    project_id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL REFERENCES application.organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    project_owner_id BIGINT NOT NULL REFERENCES application.users(user_id),
    project_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    project_updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    project_budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    project_status VARCHAR(50) NOT NULL,
    project_start_date DATE,
    project_end_date DATE,
    UNIQUE(org_id, project_name)
);

DROP TABLE IF EXISTS application.tasks CASCADE;
CREATE TABLE application.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES application.projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_assigned_to BIGINT REFERENCES application.users(user_id),
    task_created_by BIGINT NOT NULL REFERENCES application.users(user_id),
    task_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    task_updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    task_due_date DATE,
    task_priority VARCHAR(50) NOT NULL,
    task_status VARCHAR(50) NOT NULL,
    task_estimated_hours NUMERIC(8, 2),
    task_actual_hours NUMERIC(8, 2)
);

DROP TABLE IF EXISTS application.task_comments CASCADE;
CREATE TABLE application.task_comments (
    comment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES application.tasks(task_id),
    comment_author_id BIGINT NOT NULL REFERENCES application.users(user_id),
    comment_text TEXT NOT NULL,
    comment_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    comment_updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    comment_is_deleted BOOLEAN NOT NULL DEFAULT FALSE
);

DROP TABLE IF EXISTS application.audit_logs CASCADE;
CREATE TABLE application.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    audit_user_id BIGINT NOT NULL REFERENCES application.users(user_id),
    audit_org_id BIGINT NOT NULL REFERENCES application.organizations(org_id),
    audit_table_name VARCHAR(255) NOT NULL,
    audit_operation VARCHAR(50) NOT NULL,
    audit_record_id BIGINT NOT NULL,
    audit_old_values JSON,
    audit_new_values JSON,
    audit_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    audit_user_agent TEXT
);

DROP TABLE IF EXISTS application.notifications CASCADE;
CREATE TABLE application.notifications (
    notification_id BIGSERIAL PRIMARY KEY,
    notification_recipient_id BIGINT NOT NULL REFERENCES application.users(user_id),
    notification_sender_id BIGINT REFERENCES application.users(user_id),
    notification_type VARCHAR(100) NOT NULL,
    notification_title VARCHAR(255) NOT NULL,
    notification_message TEXT NOT NULL,
    notification_related_entity_type VARCHAR(100),
    notification_related_entity_id BIGINT,
    notification_is_read BOOLEAN NOT NULL DEFAULT FALSE,
    notification_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notification_read_at TIMESTAMP
);

DROP TABLE IF EXISTS application.task_attachments CASCADE;
CREATE TABLE application.task_attachments (
    attachment_id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL REFERENCES application.tasks(task_id),
    attachment_filename VARCHAR(500) NOT NULL,
    attachment_file_size BIGINT NOT NULL,
    attachment_mime_type VARCHAR(100) NOT NULL,
    attachment_uploaded_by BIGINT NOT NULL REFERENCES application.users(user_id),
    attachment_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    attachment_storage_path VARCHAR(500) NOT NULL
);

DROP TABLE IF EXISTS application.project_members CASCADE;
CREATE TABLE application.project_members (
    member_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES application.projects(project_id),
    user_id BIGINT NOT NULL REFERENCES application.users(user_id),
    member_role VARCHAR(100) NOT NULL,
    member_joined_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    member_access_level VARCHAR(50) NOT NULL,
    UNIQUE(project_id, user_id)
);

DROP TABLE IF EXISTS application.organization_settings CASCADE;
CREATE TABLE application.organization_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    org_id BIGINT NOT NULL UNIQUE REFERENCES application.organizations(org_id),
    setting_allow_public_projects BOOLEAN NOT NULL DEFAULT FALSE,
    setting_require_2fa BOOLEAN NOT NULL DEFAULT FALSE,
    setting_max_project_members INTEGER NOT NULL DEFAULT 100,
    setting_max_file_upload_size_mb INTEGER NOT NULL DEFAULT 50,
    setting_retention_days INTEGER NOT NULL DEFAULT 365,
    setting_updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    setting_updated_by BIGINT REFERENCES application.users(user_id)
);

CREATE INDEX idx_users_org_id ON application.users(org_id);
CREATE INDEX idx_users_email ON application.users(user_email);
CREATE INDEX idx_users_status ON application.users(user_status);
CREATE INDEX idx_projects_org_id ON application.projects(org_id);
CREATE INDEX idx_projects_owner ON application.projects(project_owner_id);
CREATE INDEX idx_projects_status ON application.projects(project_status);
CREATE INDEX idx_tasks_project_id ON application.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON application.tasks(task_assigned_to);
CREATE INDEX idx_tasks_status ON application.tasks(task_status);
CREATE INDEX idx_tasks_priority ON application.tasks(task_priority);
CREATE INDEX idx_comments_task_id ON application.task_comments(task_id);
CREATE INDEX idx_comments_author ON application.task_comments(comment_author_id);
CREATE INDEX idx_audit_user ON application.audit_logs(audit_user_id);
CREATE INDEX idx_audit_table ON application.audit_logs(audit_table_name);
CREATE INDEX idx_audit_created ON application.audit_logs(audit_created_at);
CREATE INDEX idx_notifications_recipient ON application.notifications(notification_recipient_id);
CREATE INDEX idx_notifications_read ON application.notifications(notification_is_read);
CREATE INDEX idx_attachments_task ON application.task_attachments(task_id);
CREATE INDEX idx_attachments_uploaded_by ON application.task_attachments(attachment_uploaded_by);
CREATE INDEX idx_members_project ON application.project_members(project_id);
CREATE INDEX idx_members_user ON application.project_members(user_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA application TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE application.organizations, application.users, application.projects, application.tasks, application.task_comments, application.notifications, application.task_attachments, application.project_members TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA application TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA application TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA application TO app_user;