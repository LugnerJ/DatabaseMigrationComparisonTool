DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT, UPDATE ON project_tasks TO dev_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 92000, 1);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level) VALUES (50, 'Cloud Migration', '2023-01-01', '2024-01-01', 'Active', 1);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (1001, 50, 101, 'Setup VPC', 40, 35, 100);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (1002, 50, 102, 'Database Migration', 80, 75, 90);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deadline_date DATE;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN phone_extension INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN cost_center_id INTEGER;

-- Ensure transaction continuity with dummy inserts
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (3, 'Sales', 'Building C', 200000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (4, 'Marketing', 'Building D', 150000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (5, 'Support', 'Building E', 120000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'c@company.com', 70000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (104, 'David', 'White', 'd@company.com', 75000, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, salary, dept_id) VALUES (105, 'Eve', 'Green', 'e@company.com', 80000, 3);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level) VALUES (51, 'Sales Dashboard', '2023-06-01', '2023-12-31', 'Planning', 2);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level) VALUES (52, 'Marketing Campaign', '2023-09-01', '2024-03-01', 'Active', 3);
INSERT INTO projects (proj_id, proj_name, start_date, end_date, status, priority_level) VALUES (53, 'Ticket Portal', '2023-10-01', '2024-02-01', 'Active', 2);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (2001, 51, 104, 'Design Mockups', 20, 15, 80);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (2002, 51, 105, 'API Integration', 50, 45, 50);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (2003, 52, 103, 'Social Media Setup', 30, 10, 20);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (2004, 53, 101, 'Bug Fixes', 100, 20, 10);
INSERT INTO project_tasks (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (2005, 53, 102, 'Load Testing', 60, 0, 0);

ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE projects RENAME TO initiative_log;
ALTER TABLE project_tasks RENAME TO task_registry;
ALTER TABLE departments RENAME TO corporate_units;

ALTER TABLE staff_directory ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE initiative_log ADD COLUMN fiscal_year INTEGER;
ALTER TABLE task_registry ADD COLUMN owner_id INTEGER;
ALTER TABLE corporate_units ADD COLUMN head_of_department VARCHAR(100);

-- Finalizing schema
INSERT INTO corporate_units (dept_id, dept_name, office_location, budget) VALUES (6, 'R&D', 'Lab 1', 999999.99);
INSERT INTO staff_directory (emp_id, first_name, last_name, email, salary, dept_id) VALUES (201, 'Frank', 'Zappa', 'frank@company.com', 95000, 6);
INSERT INTO initiative_log (proj_id, proj_name, start_date, end_date, status, priority_level) VALUES (99, 'Quantum Research', '2024-01-01', '2025-01-01', 'Planning', 1);
INSERT INTO task_registry (task_id, proj_id, assigned_to, task_description, estimated_hours, actual_hours, completion_percentage) VALUES (9001, 99, 201, 'Testing', 500, 0, 0);