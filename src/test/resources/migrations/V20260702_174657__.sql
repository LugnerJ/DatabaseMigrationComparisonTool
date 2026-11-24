DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS analytics_user;
DROP ROLE IF EXISTS support_user;
DROP ROLE IF EXISTS data_engineer;

DROP SCHEMA IF EXISTS analytics CASCADE;

DROP TABLE IF EXISTS attachments CASCADE;
DROP TABLE IF EXISTS comments CASCADE;
DROP TABLE IF EXISTS project_tags CASCADE;
DROP TABLE IF EXISTS tags CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS sessions CASCADE;
DROP TABLE IF EXISTS analytics.audit_logs CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;

CREATE ROLE app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analytics_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE support_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_engineer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS analytics;

CREATE TABLE organizations (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT true,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (organization_id) REFERENCES organizations(id) ON DELETE CASCADE
);

CREATE TABLE projects (
    id BIGSERIAL PRIMARY KEY,
    organization_id BIGINT NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) NOT NULL DEFAULT 'active',
    start_date DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date DATE,
    created_by BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (organization_id) REFERENCES organizations(id) ON DELETE CASCADE,
    FOREIGN KEY (created_by) REFERENCES users(id)
);

CREATE TABLE tasks (
    id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assignee_id BIGINT,
    priority INTEGER NOT NULL DEFAULT 0,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    due_date DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (assignee_id) REFERENCES users(id)
);

CREATE TABLE comments (
    id BIGSERIAL PRIMARY KEY,
    task_id BIGINT NOT NULL,
    author_id BIGINT NOT NULL,
    content TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE,
    FOREIGN KEY (author_id) REFERENCES users(id)
);

CREATE TABLE tags (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE project_tags (
    project_id BIGINT NOT NULL,
    tag_id BIGINT NOT NULL,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    PRIMARY KEY (project_id, tag_id),
    FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    FOREIGN KEY (tag_id) REFERENCES tags(id) ON DELETE CASCADE
);

CREATE TABLE attachments (
    id BIGSERIAL PRIMARY KEY,
    comment_id BIGINT,
    task_id BIGINT,
    file_name VARCHAR(255) NOT NULL,
    content BYTEA NOT NULL,
    content_type VARCHAR(100) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    FOREIGN KEY (comment_id) REFERENCES comments(id) ON DELETE CASCADE,
    FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE
);

CREATE TABLE sessions (
    id VARCHAR(64) PRIMARY KEY,
    user_id BIGINT NOT NULL,
    last_active_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    expires_at TIMESTAMPTZ NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE TABLE analytics.audit_logs (
    id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    operation VARCHAR(20) NOT NULL,
    performed_by BIGINT,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    details TEXT
);

REVOKE ALL ON SCHEMA public FROM public;
REVOKE ALL ON SCHEMA analytics FROM public;

GRANT USAGE ON SCHEMA public TO app_admin, analytics_user, support_user, data_engineer;
GRANT USAGE ON SCHEMA analytics TO app_admin, analytics_user, support_user, data_engineer;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT SELECT ON TABLE organizations TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE organizations TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT SELECT ON TABLE users TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE users TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT SELECT ON TABLE projects TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE projects TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT SELECT ON TABLE tasks TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE tasks TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE comments TO app_admin;
GRANT SELECT ON TABLE comments TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE comments TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE tags TO app_admin;
GRANT SELECT ON TABLE tags TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE tags TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE project_tags TO app_admin;
GRANT SELECT ON TABLE project_tags TO analytics_user;
GRANT INSERT, UPDATE ON TABLE project_tags TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE attachments TO app_admin;
GRANT SELECT ON TABLE attachments TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE attachments TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE sessions TO app_admin;
GRANT SELECT ON TABLE sessions TO analytics_user, support_user;
GRANT INSERT, UPDATE ON TABLE sessions TO data_engineer;

GRANT ALL PRIVILEGES ON TABLE analytics.audit_logs TO analytics_user;
GRANT SELECT ON TABLE analytics.audit_logs TO app_admin, support_user;
GRANT INSERT ON TABLE analytics.audit_logs TO data_engineer;