DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS report_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE report_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON departments TO report_user;
GRANT SELECT ON employees TO report_user;
GRANT SELECT ON projects TO report_user;
GRANT SELECT ON project_tasks TO report_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Berlin', 150000.00);

INSERT INTO employees (emp_id, full_name, email, dept_id, salary) VALUES (101, 'Alice Smith', 'alice@company.com', 1, 85000.00);
INSERT INTO employees (emp_id, full_name, email, dept_id, salary) VALUES (102, 'Bob Johnson', 'bob@company.com', 1, 90000.00);
INSERT INTO employees (emp_id, full_name, email, dept_id, salary) VALUES (103, 'Charlie Brown', 'charlie@company.com', 2, 75000.00);

INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (5001, 'Cloud Migration', '2024-01-01', '2024-12-31', 'In Progress');
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status) VALUES (5002, 'Brand Overhaul', '2024-03-01', '2024-09-01', 'Planning');

INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, priority, deadline) VALUES (9001, 5001, 'Setup Kubernetes Cluster', 101, 1, '2024-02-15');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, priority, deadline) VALUES (9002, 5001, 'Database Schema Migration', 102, 2, '2024-03-01');
INSERT INTO project_tasks (task_id, proj_id, task_description, assigned_to, priority, deadline) VALUES (9003, 5002, 'Design New Logo', 103, 3, '2024-04-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN joined_at DATE;
ALTER TABLE project_members ADD COLUMN assigned_department VARCHAR(100);
ALTER TABLE employees ADD COLUMN seniority_rank INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_per_week NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN primary_resource BOOLEAN;
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE employees ADD COLUMN bank_account_details TEXT;
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN compliance_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN platform_tags TEXT;