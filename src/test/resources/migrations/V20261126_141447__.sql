DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_logs;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_auditor;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE employee_logs (
    log_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    log_action VARCHAR(20),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(emp_id),
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;

GRANT SELECT ON employees TO system_auditor;
GRANT SELECT ON departments TO system_auditor;
GRANT SELECT ON employee_logs TO system_auditor;
GRANT SELECT ON projects TO system_auditor;

INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (2, 'HR', 150000.00, 'Building B');
INSERT INTO departments (dept_id, dept_name, budget, location) VALUES (3, 'Marketing', 250000.00, 'Building C');

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2019-05-22', 92000.00, 1, 'Tech Lead');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES (103, 'Alice', 'Brown', 'alice.b@corp.com', '2021-08-10', 70000.00, 2, 'HR Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, budget_allocated) VALUES (501, 'Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 102, 50000.00);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id, budget_allocated) VALUES (502, 'Cloud Transition', '2023-06-01', '2024-06-01', 'Planned', 101, 75000.00);

INSERT INTO project_members (project_id, emp_id, role_name) VALUES (501, 101, 'Backend Developer');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (501, 102, 'Project Lead');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (502, 101, 'Architect');

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, priority) VALUES (501, 'Setup PostgreSQL 16', 101, '2023-02-15', 1);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, priority) VALUES (501, 'Optimize Queries', 102, '2023-03-01', 2);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date, priority) VALUES (502, 'Design Cloud Architecture', 101, '2023-07-01', 1);

INSERT INTO employee_logs (emp_id, log_action, details) VALUES (101, 'LOGIN', 'User accessed system from VPN');
INSERT INTO employee_logs (emp_id, log_action, details) VALUES (102, 'TASK_UPDATE', 'Project 501 updated by lead');
INSERT INTO employee_logs (emp_id, log_action, details) VALUES (103, 'QUERY', 'Audited department logs');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_members ADD COLUMN assigned_node VARCHAR(50);
ALTER TABLE employee_logs ADD COLUMN error_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN department_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE projects ADD COLUMN kpi_metric NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE employees ADD COLUMN passport_info VARCHAR(50);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN is_subcontractor BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_logs ADD COLUMN terminal_id VARCHAR(20)