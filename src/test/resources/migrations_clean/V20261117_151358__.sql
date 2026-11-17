DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    action_type VARCHAR(50),
    details TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_logs TO service_app;

GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON department_members TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON task_assignments TO analyst_user;
GRANT SELECT ON project_logs TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE department_members ADD COLUMN role_title VARCHAR(100);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN budget_approved_by VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN actor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE department_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE department_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE department_members ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE employees ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE department_members ADD COLUMN probation_end_date DATE;