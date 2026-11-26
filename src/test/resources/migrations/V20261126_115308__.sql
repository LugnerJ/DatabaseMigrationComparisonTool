DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS system_configurations;
DROP TABLE IF EXISTS user_preferences;
DROP TABLE IF EXISTS security_tokens;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_reader;
CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_key VARCHAR(255) NOT NULL,
    org_value VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_count INTEGER DEFAULT 0,
    budget NUMERIC(15, 2),
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    entity_type VARCHAR(50),
    entity_id INTEGER,
    action_performed VARCHAR(100),
    performed_by INTEGER REFERENCES users(user_id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_configurations (
    config_key VARCHAR(100) PRIMARY KEY,
    config_value VARCHAR(255),
    is_encrypted BOOLEAN DEFAULT FALSE
);
CREATE TABLE user_preferences (
    pref_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    theme VARCHAR(20),
    notifications_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE security_tokens (
    token_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    token_string VARCHAR(512),
    expires_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
INSERT INTO company_departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO users (username, email, dept_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO projects (project_name, owner_id, status) VALUES ('Migration Alpha', 1, 'IN_PROGRESS');
INSERT INTO system_configurations (config_key, config_value) VALUES ('max_connections', '100');
INSERT INTO system_configurations (config_key, config_value) VALUES ('maintenance_mode', 'false');
INSERT INTO organization_metadata (org_key, org_value) VALUES ('env', 'production');
INSERT INTO organization_metadata (org_key, org_value) VALUES ('version', '1.0.0');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup completed');
INSERT INTO user_preferences (user_id, theme) VALUES (1, 'dark');
INSERT INTO security_tokens (user_id, token_string) VALUES (1, 'abc-123-xyz');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);
INSERT INTO audit_logs (entity_type, entity_id, action_performed, performed_by) VALUES ('project', 1, 'CREATE', 1);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO company_departments (dept_name, budget) VALUES ('HR', 100000.00);
INSERT INTO users (username, email, dept_id) VALUES ('hr_lead', 'hr@corp.com', 3);
INSERT INTO projects (project_name, owner_id, status) VALUES ('Retention Strategy', 2, 'PLANNED');
INSERT INTO system_configurations (config_key, config_value) VALUES ('timeout', '300');
INSERT INTO organization_metadata (org_key, org_value) VALUES ('region', 'us-east');
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Draft Policy', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Pending review');
INSERT INTO user_preferences (user_id, theme) VALUES (2, 'light');
INSERT INTO security_tokens (user_id, token_string) VALUES (2, 'def-456-uvw');
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 2);
INSERT INTO audit_logs (entity_type, entity_id, action_performed, performed_by) VALUES ('project', 2, 'CREATE', 2);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Manager');
INSERT INTO company_departments (dept_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO users (username, email, dept_id) VALUES ('sales_lead', 'sales@corp.com', 4);
INSERT INTO projects (project_name, owner_id, status) VALUES ('Q4 Targets', 3, 'ACTIVE');
INSERT INTO system_configurations (config_key, config_value) VALUES ('retention_days', '90');
INSERT INTO organization_metadata (org_key, org_value) VALUES ('currency', 'USD');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Review targets', 1);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Ready for approval');
INSERT INTO user_preferences (user_id, theme) VALUES (3, 'dark');
INSERT INTO security_tokens (user_id, token_string) VALUES (3, 'ghi-789-rst');
INSERT INTO project_assignments (task_id, user_id) VALUES (3, 3);
INSERT INTO audit_logs (entity_type, entity_id, action_performed, performed_by) VALUES ('project', 3, 'CREATE', 3);
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Lead');
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE user_preferences ADD COLUMN font_size INTEGER DEFAULT 12;
ALTER TABLE system_configurations ADD COLUMN description TEXT;
ALTER TABLE security_tokens ADD COLUMN revoked BOOLEAN DEFAULT FALSE;