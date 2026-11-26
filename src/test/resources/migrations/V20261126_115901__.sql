DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS app_user;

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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO employee_role;
GRANT SELECT ON employees TO employee_role;
GRANT SELECT ON projects TO employee_role;
GRANT SELECT ON project_tasks TO employee_role;
GRANT SELECT ON project_assignments TO employee_role;

GRANT manager_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Human Resources', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Research', 'Lab 1', 750000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000.00);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 92000.00);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 60000.00);
INSERT INTO employees VALUES (104, 'David', 'Wilson', 'david@company.com', 3, '2022-07-19', 70000.00);
INSERT INTO employees VALUES (105, 'Eve', 'Davis', 'eve@company.com', 4, '2023-01-10', 75000.00);

INSERT INTO projects VALUES (10, 'Cloud Migration', '2024-01-01', '2024-12-31', 'Active', 1);
INSERT INTO projects VALUES (11, 'UI Redesign', '2024-02-01', '2024-06-30', 'Planned', 2);
INSERT INTO projects VALUES (12, 'Security Audit', '2024-03-01', '2024-05-31', 'Active', 1);
INSERT INTO projects VALUES (13, 'Market Analysis', '2024-04-01', '2024-08-31', 'Planned', 3);
INSERT INTO projects VALUES (14, 'HR Portal', '2024-05-01', '2024-11-30', 'Active', 2);

INSERT INTO project_tasks VALUES (1, 10, 'Setup Server', 'Configure AWS environment', 101, '2024-02-01');
INSERT INTO project_tasks VALUES (2, 10, 'Migrate DB', 'Export and import data', 102, '2024-03-01');
INSERT INTO project_tasks VALUES (3, 11, 'Draft Wireframes', 'Create mockups for new UI', 104, '2024-04-01');
INSERT INTO project_tasks VALUES (4, 12, 'Vulnerability Scan', 'Run automated security checks', 101, '2024-04-15');
INSERT INTO project_tasks VALUES (5, 14, 'Design DB', 'Define schemas for HR system', 103, '2024-06-01');

INSERT INTO project_assignments VALUES (1, 10, 101, 'Lead Architect', 160);
INSERT INTO project_assignments VALUES (2, 10, 102, 'Database Admin', 120);
INSERT INTO project_assignments VALUES (3, 11, 104, 'Designer', 80);
INSERT INTO project_assignments VALUES (4, 12, 101, 'Security Specialist', 40);
INSERT INTO project_assignments VALUES (5, 14, 103, 'HR Consultant', 60);

ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);