DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    parent_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE department_hierarchy (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL,
    supervisor_id INTEGER,
    priority_level INTEGER DEFAULT 1,
    region_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    role_name VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP WITH TIME ZONE,
    account_status VARCHAR(20) DEFAULT 'ACTIVE'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'PLANNING',
    estimated_cost NUMERIC(15, 2)
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    metadata_key VARCHAR(100),
    metadata_value TEXT,
    tag_list TEXT[],
    access_count INTEGER DEFAULT 0
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    task_description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 1
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_data TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(20)
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_metadata TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_hierarchy TO service_app_user;
GRANT SELECT, INSERT ON system_logs TO service_app_user;

GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON system_logs TO reporting_user;

INSERT INTO departments (name, budget_limit) VALUES ('Engineering', 500000.00), ('Marketing', 200000.00), ('Sales', 300000.00);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE system_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(100);

INSERT INTO users (username, email, role_name, is_admin) VALUES ('admin_root', 'admin@corp.com', 'SUPERUSER', TRUE);
INSERT INTO projects (project_name, status, estimated_cost) VALUES ('Database Migration', 'IN_PROGRESS', 75000.00);

CREATE INDEX idx_user_dept ON users(department_id);
CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_logs_time ON system_logs(logged_at);

ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO project_tasks (project_id, task_description, complexity_score) VALUES (1, 'Schema Validation', 5);
INSERT INTO project_tasks (project_id, task_description, complexity_score) VALUES (1, 'Data Migration Script', 8);
INSERT INTO project_tasks (project_id, task_description, complexity_score) VALUES (1, 'Performance Tuning', 7);

INSERT INTO system_logs (event_type, severity_level, event_data) VALUES ('MIGRATION_START', 'INFO', 'Starting deployment');
INSERT INTO system_logs (event_type, severity_level, event_data) VALUES ('USER_CREATION', 'INFO', 'Created service users');

ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);

INSERT INTO department_hierarchy (department_id, priority_level) SELECT id, 1 FROM departments;

INSERT INTO project_metadata (project_id, metadata_key, metadata_value) VALUES (1, 'environment', 'production');
INSERT INTO project_metadata (project_id, metadata_key, metadata_value) VALUES (1, 'region', 'us-east-1');

ALTER TABLE system_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN trace_data TEXT;

INSERT INTO system_logs (event_type, severity_level, event_data) VALUES ('MIGRATION_END', 'INFO', 'Deployment finished');