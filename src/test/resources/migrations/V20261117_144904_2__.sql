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
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@example.com', '2021-03-22', 72000, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, manager_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 150000, 101);
INSERT INTO project_members (project_id, emp_id, role) VALUES (501, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role) VALUES (501, 102, 'Developer');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (501, 'Setup Environment', 1, 40, 102);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (501, 'Database Schema', 2, 80, 101);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 100000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@example.com', '2019-06-01', 65000, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'David', 'Miller', 'david@example.com', '2022-09-10', 58000, 3);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, manager_id) VALUES (502, 'Brand Overhaul', '2023-06-01', '2024-06-01', 'Planned', 50000, 103);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to) VALUES (502, 'Design Concepts', 1, 120, 103);

ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_members ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN total_expense NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);

UPDATE employees SET middle_name = 'J' WHERE emp_id = 101;
UPDATE employees SET office_number = 'A-101' WHERE emp_id = 101;
UPDATE departments SET phone_extension = 'x123' WHERE dept_id = 1;
UPDATE projects SET risk_level = 2 WHERE project_id = 501;
UPDATE project_tasks SET completion_percentage = 50 WHERE task_id = 1;
UPDATE project_tasks SET is_critical = TRUE WHERE task_id = 2;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Operations', 'Building E', 450000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Eve', 'Davis', 'eve@example.com', '2021-11-11', 95000, 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, budget_allocated, manager_id) VALUES (503, 'Global Expansion', '2024-01-01', '2025-01-01', 'Planned', 500000, 105);

ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

UPDATE departments SET is_active = TRUE WHERE dept_id = 1;
UPDATE projects SET owner_team = 'Product' WHERE project_id = 501;
UPDATE employees SET certifications = 'AWS, PMP' WHERE emp_id = 101;
UPDATE project_tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE project_tasks SET tags = 'infrastructure, setup' WHERE task_id = 1;

COMMIT;