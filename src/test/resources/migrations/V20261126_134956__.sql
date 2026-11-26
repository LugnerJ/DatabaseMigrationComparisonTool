DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS configurations;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS tags;
DROP TABLE IF EXISTS attachment_meta;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id VARCHAR(50)
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    biography TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title VARCHAR(500) NOT NULL,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    user_id INTEGER,
    action_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    log_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE configurations (
    key VARCHAR(100) PRIMARY KEY,
    value VARCHAR(1000),
    environment VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    parent_id INTEGER REFERENCES categories(id)
);

CREATE TABLE tags (
    id SERIAL PRIMARY KEY,
    tag_name VARCHAR(50) UNIQUE NOT NULL,
    usage_count INTEGER DEFAULT 0
);

CREATE TABLE attachment_meta (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    filename VARCHAR(500),
    file_path TEXT,
    file_size BIGINT,
    mime_type VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON configurations TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tags TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON attachment_meta TO service_app;

GRANT SELECT ON organizations TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON audit_logs TO analyst_user;

ALTER TABLE projects ADD COLUMN version_hash VARCHAR(64);
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE organizations ADD COLUMN metadata_blob TEXT;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE configurations ADD COLUMN is_encrypted BOOLEAN DEFAULT FALSE;
ALTER TABLE categories ADD COLUMN slug VARCHAR(100);
ALTER TABLE tags ADD COLUMN color_code VARCHAR(7);

CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_audit_time ON audit_logs(log_time);
CREATE INDEX idx_org_active ON organizations(is_active);

INSERT INTO organizations (name, tax_id) VALUES ('Default Corp', 'TAX-001');
INSERT INTO configurations (key, value, environment) VALUES ('app_version', '1.0.0', 'production');
INSERT INTO tags (tag_name, color_code) VALUES ('urgent', '#FF0000');
INSERT INTO categories (name, slug) VALUES ('Development', 'dev');