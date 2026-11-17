DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email_address VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    login_count INTEGER DEFAULT 0,
    last_login_attempt TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    budget INTEGER,
    established_date DATE
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    hired_at DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    project_lead_id INTEGER REFERENCES users(user_id),
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(20),
    priority_level INTEGER,
    estimated_cost INTEGER,
    total_hours_allocated INTEGER
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON department_staff TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

INSERT INTO users (username, email_address) VALUES ('admin_user', 'admin@example.com');
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Engineering', 'ENG', 500000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Marketing', 'MKT', 250000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Sales', 'SLS', 150000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('HR', 'HRD', 100000);
INSERT INTO departments (dept_name, dept_code, budget) VALUES ('Finance', 'FIN', 200000);

INSERT INTO projects (project_name, project_lead_id, project_status, priority_level) VALUES ('Alpha', 1, 'IN_PROGRESS', 1);
INSERT INTO projects (project_name, project_lead_id, project_status, priority_level) VALUES ('Beta', 1, 'PLANNING', 2);
INSERT INTO projects (project_name, project_lead_id, project_status, priority_level) VALUES ('Gamma', 1, 'COMPLETED', 3);

INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Design database schema', 1);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Setup API endpoints', 2);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (2, 'Market research', 1);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (2, 'Brand development', 2);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (3, 'Documentation review', 3);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN temporary_token VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN dark_mode_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN signature_text TEXT;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN session_id VARCHAR(100);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN ticket_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE project_tasks ADD COLUMN notes TEXT;