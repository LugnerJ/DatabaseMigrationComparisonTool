DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_id TEXT UNIQUE
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    dept_code VARCHAR(10) UNIQUE,
    budget NUMERIC(15, 2),
    headcount_limit INT
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    job_title TEXT
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INT,
    status TEXT
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INT,
    actual_hours INT
);
CREATE TABLE task_assignments (
    assignment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    emp_id INT REFERENCES employees(emp_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organizations TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT ON organizations TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_assignments TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
INSERT INTO organizations (org_id, org_name, tax_id) VALUES (1, 'Tech Global Corp', 'TX-998877');
INSERT INTO departments (dept_id, org_id, dept_name, dept_code) VALUES (10, 1, 'Engineering', 'ENG');
INSERT INTO departments (dept_id, org_id, dept_name, dept_code) VALUES (11, 1, 'Human Resources', 'HR');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (101, 10, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email) VALUES (102, 10, 'Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO projects (project_id, dept_id, project_name, start_date) VALUES (500, 10, 'Cloud Migration', '2023-01-01');
INSERT INTO tasks (task_id, project_id, title) VALUES (1001, 500, 'Database Setup');
INSERT INTO tasks (task_id, project_id, title) VALUES (1002, 500, 'API Integration');
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (9001, 1001, 101);
INSERT INTO task_assignments (assignment_id, task_id, emp_id) VALUES (9002, 1002, 102);
INSERT INTO project_members (member_id, project_id, emp_id) VALUES (8001, 500, 101);
INSERT INTO project_members (member_id, project_id, emp_id) VALUES (8002, 500, 102);
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN city TEXT;
ALTER TABLE employees ADD COLUMN state TEXT;
ALTER TABLE employees ADD COLUMN zip_code TEXT;
ALTER TABLE employees ADD COLUMN country TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE tasks ADD COLUMN severity TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INT;
ALTER TABLE tasks ADD COLUMN reviewer_id INT;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN git_branch_name TEXT;
ALTER TABLE tasks ADD COLUMN requires_qa BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN is_blocker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE departments ADD COLUMN division_name TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE departments ADD COLUMN profit_center_id TEXT;
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN working_hours_start TIME;
ALTER TABLE departments ADD COLUMN working_hours_end TIME;
ALTER TABLE departments ADD COLUMN manager_emp_id INT;
ALTER TABLE organizations ADD COLUMN foundation_year INT;
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN contact_email TEXT;
ALTER TABLE organizations ADD COLUMN legal_registration_number TEXT;
ALTER TABLE organizations ADD COLUMN primary_industry TEXT;
ALTER TABLE organizations ADD COLUMN headquarters_address TEXT;
ALTER TABLE organizations ADD COLUMN total_employees_count INT;
ALTER TABLE organizations ADD COLUMN board_member_names TEXT;
ALTER TABLE organizations ADD COLUMN stock_ticker_symbol TEXT;
ALTER TABLE organizations ADD COLUMN is_publicly_traded BOOLEAN DEFAULT FALSE;