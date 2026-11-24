DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    location VARCHAR(255),
    birth_date DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    tax_id VARCHAR(100),
    headquarters VARCHAR(255)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(255) NOT NULL,
    floor_number INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    description TEXT,
    severity VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO companies (company_name) VALUES ('Acme Corp');
INSERT INTO company_departments (company_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO projects (dept_id, project_name, budget) VALUES (1, 'Alpha', 100000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup DB', 1);
INSERT INTO system_logs (event_type, description, severity) VALUES ('INIT', 'Schema deployment complete', 'INFO');
INSERT INTO system_logs (event_type, description, severity) VALUES ('AUTH', 'Roles created', 'INFO');

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('manager_one', 'mgr1@corp.com');
INSERT INTO user_profiles (user_id, bio, location) VALUES (1, 'Systems Architect', 'NY');
INSERT INTO user_profiles (user_id, bio, location) VALUES (2, 'Backend Dev', 'SF');
INSERT INTO user_profiles (user_id, bio, location) VALUES (3, 'Frontend Dev', 'LON');

INSERT INTO company_departments (company_id, dept_name, floor_number) VALUES (1, 'Operations', 2);
INSERT INTO company_departments (company_id, dept_name, floor_number) VALUES (1, 'Marketing', 3);
INSERT INTO company_departments (company_id, dept_name, floor_number) VALUES (1, 'Sales', 4);

INSERT INTO projects (dept_id, project_name, budget, start_date) VALUES (2, 'Beta', 50000.00, '2023-01-01');
INSERT INTO projects (dept_id, project_name, budget, start_date) VALUES (3, 'Gamma', 75000.00, '2023-02-01');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Lead');

INSERT INTO project_tasks (project_id, task_name, priority, status, deadline) VALUES (2, 'Marketing Campaign', 2, 'OPEN', '2024-12-31');
INSERT INTO project_tasks (project_id, task_name, priority, status, deadline) VALUES (2, 'Ad Placement', 3, 'OPEN', '2024-11-30');
INSERT INTO project_tasks (project_id, task_name, priority, status, deadline) VALUES (1, 'Refactor Queries', 1, 'CLOSED', '2023-06-01');

INSERT INTO system_logs (event_type, description, severity) VALUES ('DATA', 'Seeded test data', 'DEBUG');
INSERT INTO system_logs (event_type, description, severity) VALUES ('PERM', 'Applied grants', 'NOTICE');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE companies ADD COLUMN website VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE system_logs ADD COLUMN session_id VARCHAR(255);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE companies ADD COLUMN industry VARCHAR(100);
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE system_logs ADD COLUMN request_method VARCHAR(10);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE companies ADD COLUMN registration_date DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER;
ALTER TABLE user_profiles ADD COLUMN qualifications TEXT;
ALTER TABLE system_logs ADD COLUMN response_code INTEGER;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN audit_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN profile_image_url TEXT;
ALTER TABLE system_logs ADD COLUMN latency_ms INTEGER;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE companies ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE system_logs ADD COLUMN user_agent TEXT;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE companies ADD COLUMN ticker_symbol VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE user_profiles ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN trace_id VARCHAR(255);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE companies ADD COLUMN revenue_group VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE company_departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachments_url TEXT;
ALTER TABLE user_profiles ADD COLUMN clearance_level INTEGER;
ALTER TABLE system_logs ADD COLUMN error_stack TEXT;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE companies ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN active_status VARCHAR(20);
ALTER TABLE system_logs ADD COLUMN environment VARCHAR(20);
ALTER TABLE users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN service_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE user_profiles ADD COLUMN certifications TEXT;
ALTER TABLE system_logs ADD COLUMN app_version VARCHAR(20)