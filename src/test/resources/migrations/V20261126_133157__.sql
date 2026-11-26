DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hired_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    depends_on_task_id INTEGER REFERENCES tasks(task_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    hourly_rate INTEGER
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', 95000, 1);
INSERT INTO projects (title, priority) VALUES ('Cloud Migration', 1);
INSERT INTO projects (title, priority) VALUES ('Legacy Cleanup', 2);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup VPC', 'Pending');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Migrate DB', 'Pending');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO audit_logs (table_name, action_type, executed_by) VALUES ('projects', 'INSERT', 'admin');

GRANT SELECT, INSERT, UPDATE ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT ALL PRIVILEGES ON projects TO manager_user;
GRANT ALL PRIVILEGES ON tasks TO manager_user;
GRANT ALL PRIVILEGES ON audit_logs TO manager_user;
GRANT SELECT ON departments TO manager_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN blocker_flag BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN error_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN department_owner INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN payload_summary TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN application_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50)