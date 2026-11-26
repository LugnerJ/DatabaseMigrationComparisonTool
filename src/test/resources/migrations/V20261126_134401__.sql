DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app_user;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    password_hash VARCHAR(255) NOT NULL
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    website VARCHAR(255),
    established_date DATE,
    contact_email VARCHAR(255)
);
CREATE TABLE organization_departments (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    name VARCHAR(150) NOT NULL,
    code VARCHAR(20),
    location VARCHAR(200)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;
ALTER TABLE users ADD COLUMN IF NOT EXISTS internal_notes TEXT;
ALTER TABLE users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS tax_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN IF NOT EXISTS registration_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS cost_center VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule TEXT;
INSERT INTO users (username, email, password_hash) VALUES ('admin', 'admin@sys.local', 'hash_value_placeholder');
INSERT INTO organizations (name, industry) VALUES ('Default Corp', 'Technology');
INSERT INTO projects (name, status) VALUES ('Initial Setup', 'Planning');
INSERT INTO project_tasks (project_id, title) VALUES (1, 'System Initialization');
INSERT INTO users (username, email, password_hash) VALUES ('dev_user', 'dev@sys.local', 'pwd123');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO organization_departments (org_id, name) VALUES (1, 'Engineering');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
UPDATE projects SET status = 'Active' WHERE id = 1;
UPDATE user_profiles SET bio = 'Migration Specialist' WHERE user_id = 1;
UPDATE users SET login_attempts = 0 WHERE id = 1;
DELETE FROM project_tasks WHERE id = 1 AND FALSE;
REVOKE ALL PRIVILEGES ON TABLE users FROM service_app_user;
GRANT SELECT ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO service_app_user;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP;
ALTER TABLE organization_departments ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
INSERT INTO users (username, email, password_hash) VALUES ('manager_bot', 'mgr@sys.local', 'secret');
INSERT INTO user_profiles (user_id, first_name) VALUES (3, 'Bot');
INSERT INTO organizations (name) VALUES ('Sub-Org A');
INSERT INTO projects (name, org_id) VALUES ('Maintenance', 2);
UPDATE projects SET budget = 10000.00 WHERE id = 1;
INSERT INTO project_tasks (project_id, title) VALUES (2, 'DB Maintenance');
ALTER TABLE users ADD COLUMN IF NOT EXISTS theme_preference VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE organization_departments ADD COLUMN IF NOT EXISTS active BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_linkedin VARCHAR(255);
INSERT INTO users (username, email, password_hash) VALUES ('viewer', 'view@sys.local', 'view');
INSERT INTO user_profiles (user_id, first_name) VALUES (4, 'Observer');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_app_user;