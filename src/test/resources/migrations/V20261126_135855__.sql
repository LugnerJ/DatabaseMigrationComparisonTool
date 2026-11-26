DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    grade_level SMALLINT,
    phone_number VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    manager_id INTEGER REFERENCES employees(emp_id),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    description TEXT,
    is_internal BOOLEAN
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    joined_date DATE,
    PRIMARY KEY (project_id, emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE company_metadata (
    meta_key VARCHAR(50) PRIMARY KEY,
    meta_value VARCHAR(255),
    updated_at TIMESTAMP
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget_allocation, location_code) VALUES (1, 'Engineering', 500000.00, 101);
INSERT INTO departments (dept_id, dept_name, budget_allocation, location_code) VALUES (2, 'Human Resources', 150000.00, 102);
INSERT INTO departments (dept_id, dept_name, budget_allocation, location_code) VALUES (3, 'Finance', 200000.00, 103);
INSERT INTO departments (dept_id, dept_name, budget_allocation, location_code) VALUES (4, 'Marketing', 300000.00, 104);
INSERT INTO departments (dept_id, dept_name, budget_allocation, location_code) VALUES (5, 'Sales', 450000.00, 105);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade_level) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, 95000, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade_level) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, 88000, 4);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade_level) VALUES (103, 'Charlie', 'Davis', 'charlie@company.com', 2, 75000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade_level) VALUES (104, 'Diana', 'Evans', 'diana@company.com', 3, 92000, 5);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary, grade_level) VALUES (105, 'Eve', 'Foster', 'eve@company.com', 4, 82000, 4);

INSERT INTO projects (project_id, project_name, manager_id, priority_rank, is_internal) VALUES (1, 'System Upgrade', 101, 1, TRUE);
INSERT INTO projects (project_id, project_name, manager_id, priority_rank, is_internal) VALUES (2, 'Hiring Drive', 103, 2, FALSE);
INSERT INTO projects (project_id, project_name, manager_id, priority_rank, is_internal) VALUES (3, 'Budget Audit', 104, 1, TRUE);

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Server Patching', 101, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Code Review', 102, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Interview Candidates', 103, 100);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Ledger Balance', 104, 60);

INSERT INTO company_metadata (meta_key, meta_value, updated_at) VALUES ('version', '1.0.0', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (meta_key, meta_value, updated_at) VALUES ('environment', 'production', CURRENT_TIMESTAMP);
INSERT INTO company_metadata (meta_key, meta_value, updated_at) VALUES ('region', 'us-east-1', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN budget_cap INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE company_metadata ADD COLUMN deployment_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE company_metadata ADD COLUMN system_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_review_date DATE;