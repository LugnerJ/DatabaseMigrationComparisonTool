DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Chicago', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 1, 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 200000, 'in-progress', 101);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours, is_completed) VALUES (5001, 1, 102, 'Setup S3 Buckets', 1, 20, FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours, is_completed) VALUES (5002, 1, 101, 'Database Schema Design', 2, 40, TRUE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours, is_completed) VALUES (5003, 1, 102, 'Data Sync Script', 3, 30, FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours, is_completed) VALUES (5004, 1, 102, 'IAM Policy Review', 1, 10, FALSE);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority, estimated_hours, is_completed) VALUES (5005, 1, 101, 'Final Integration Tests', 2, 50, FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN current_grade INTEGER;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN technical_debt_index INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN log_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN sub_unit_count INTEGER;
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated_per_week INTEGER;
ALTER TABLE project_members ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_members ADD COLUMN remote_access_granted BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skill_tag VARCHAR(50);