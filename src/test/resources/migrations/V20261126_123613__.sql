DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    location_code VARCHAR(10)
);

CREATE TABLE department_employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100),
    is_remote BOOLEAN DEFAULT FALSE,
    office_floor INTEGER,
    access_level INTEGER
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    project_name VARCHAR(255) NOT NULL,
    deadline DATE,
    priority_level INTEGER,
    status_code VARCHAR(20),
    estimated_hours INTEGER,
    budget_allocated INTEGER,
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_employee_id INTEGER REFERENCES department_employees(id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_notes TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    email VARCHAR(255),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    theme_preference VARCHAR(20),
    login_count INTEGER DEFAULT 0
);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO app_read_user;
GRANT SELECT ON department_employees TO app_read_user;
GRANT SELECT ON projects TO app_read_user;
GRANT SELECT ON project_tasks TO app_read_user;
GRANT SELECT ON users_profiles TO app_read_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON department_employees TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_write_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN requires_approval BOOLEAN;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(5);
ALTER TABLE department_employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE department_employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE department_employees ADD COLUMN certification_level INTEGER;
ALTER TABLE department_employees ADD COLUMN home_address TEXT;
ALTER TABLE department_employees ADD COLUMN is_contractor BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE users_profiles ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN failed_login_attempts INTEGER;
ALTER TABLE users_profiles ADD COLUMN account_locked_at TIMESTAMP;

INSERT INTO departments (name, budget, manager_name, location_code, internal_code) VALUES ('Engineering', 500000, 'John Doe', 'US-NY', 'ENG-001');
INSERT INTO department_employees (department_id, full_name, email, job_title, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 'Senior Developer', 120000);
INSERT INTO projects (department_id, project_name, status_code, budget_allocated) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 50000);
INSERT INTO project_tasks (project_id, task_name, assigned_employee_id, complexity_score) VALUES (1, 'Setup CI/CD', 1, 5);
INSERT INTO users_profiles (username, full_name, is_admin) VALUES ('admin_user', 'System Administrator', TRUE);