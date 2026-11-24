DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS api_service_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'user',
    last_login TIMESTAMP,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10)
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(50) UNIQUE NOT NULL,
    founded_date DATE,
    industry VARCHAR(100),
    website_url VARCHAR(255),
    headquarters_city VARCHAR(100),
    employee_count INTEGER,
    revenue_bracket VARCHAR(20)
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget_code VARCHAR(50),
    office_location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget NUMERIC(15, 2),
    completion_percentage INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    work_allocation_percent INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_notes TEXT,
    priority_level VARCHAR(20),
    category VARCHAR(50)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    action_type VARCHAR(100),
    target_table VARCHAR(100),
    target_id INTEGER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO api_service_user;
GRANT SELECT, INSERT ON audit_logs TO api_service_user;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@system.local', 'admin');
INSERT INTO companies (name, tax_id) VALUES ('Global Tech Solutions', 'TX-99887766');
INSERT INTO projects (project_name, status, budget) VALUES ('Migration Project', 'IN_PROGRESS', 50000.00);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_logs_timestamp ON audit_logs(changed_at);
CREATE INDEX idx_members_project ON project_members(project_id);
CREATE INDEX idx_dept_company ON company_departments(company_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_tasks_due ON project_tasks(due_date);

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE companies ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN department_name SET NOT NULL;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM api_service_user;
GRANT SELECT, INSERT, UPDATE ON users TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO api_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO api_service_user;
GRANT SELECT ON companies TO api_service_user;

CREATE INDEX idx_audit_user ON audit_logs(user_id);
CREATE INDEX idx_audit_table ON audit_logs(target_table);

INSERT INTO audit_logs (action_type, target_table) VALUES ('INITIALIZATION', 'SYSTEM_SETUP');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);

ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);

ALTER TABLE audit_logs ADD COLUMN user_agent VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);