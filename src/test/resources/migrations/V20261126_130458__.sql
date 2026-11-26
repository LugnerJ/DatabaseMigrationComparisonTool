DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO analyst;
GRANT SELECT ON employees TO analyst;
GRANT SELECT ON projects TO analyst;
GRANT SELECT ON tasks TO analyst;
GRANT SELECT ON project_assignments TO analyst;
INSERT INTO departments (name, location, budget, is_active) VALUES ('Engineering', 'Building A', 500000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Marketing', 'Building B', 250000.00, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 75000, 'Junior Engineer');
INSERT INTO projects (name, start_date, end_date, priority, status, manager_id) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network architecture', 2, '2023-07-01', 40);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO departments (name, location, budget, is_active) VALUES ('Sales', 'Building C', 300000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('HR', 'Building D', 150000.00, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-01', 60000, 'Marketer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', '2022-05-10', 90000, 'Sales Manager');
INSERT INTO projects (name, start_date, end_date, priority, status, manager_id) VALUES ('Product Launch', '2023-09-01', '2023-12-01', 2, 'Planning', 3);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (2, 'Design Campaign', 'Create visual assets', 3, '2023-09-15', 80);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 4, 'Creative');
INSERT INTO departments (name, location, budget, is_active) VALUES ('Finance', 'Building E', 400000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Operations', 'Building F', 200000.00, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Edward', 'Norton', 'ed@company.com', '2021-08-20', 70000, 'HR Specialist');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (5, 'Fiona', 'Gallagher', 'fiona@company.com', '2020-02-14', 95000, 'Financial Analyst');
INSERT INTO projects (name, start_date, end_date, priority, status, manager_id) VALUES ('Annual Audit', '2024-01-01', '2024-03-01', 1, 'Not Started', 6);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (3, 'Prepare Ledger', 'Gather financial reports', 6, '2024-01-15', 120);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 6, 'Auditor');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 5, 'Assistant');
INSERT INTO departments (name, location, budget, is_active) VALUES ('IT', 'Building G', 600000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Logistics', 'Building H', 350000.00, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'George', 'Michael', 'george@company.com', '2023-01-10', 80000, 'DevOps Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Hannah', 'Abbott', 'hannah@company.com', '2022-09-05', 65000, 'Digital Marketer');
INSERT INTO projects (name, start_date, end_date, priority, status, manager_id) VALUES ('System Upgrade', '2023-10-01', '2023-11-01', 3, 'Planning', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Patch OS', 'Update servers', 7, '2023-10-15', 20);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 7, 'Tech Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 8, 'Content Specialist');
INSERT INTO departments (name, location, budget, is_active) VALUES ('Research', 'Building I', 450000.00, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Legal', 'Building J', 550000.00, TRUE);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Ian', 'Malcolm', 'ian@company.com', '2021-04-12', 110000, 'Lead Researcher');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Jane', 'Doe', 'jane@company.com', '2018-06-30', 120000, 'Legal Counsel');
INSERT INTO projects (name, start_date, end_date, priority, status, manager_id) VALUES ('New Product Patent', '2023-11-01', '2024-02-01', 2, 'Planning', 9);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (2, 'Draft Application', 'Prepare legal filings', 10, '2023-12-01', 60);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 9, 'Researcher');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 10, 'Attorney');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN first_name TO f_name;
ALTER TABLE projects RENAME COLUMN name TO proj_name;
ALTER TABLE tasks RENAME COLUMN title TO t_title;
ALTER TABLE project_assignments RENAME COLUMN role TO job_role;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_worked INTEGER DEFAULT 0;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN f_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN proj_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN t_title SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN job_role SET NOT NULL