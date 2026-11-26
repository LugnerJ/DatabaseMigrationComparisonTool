DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS data_user;

CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_head_id INTEGER,
    budget NUMERIC(15, 2),
    established_date DATE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50),
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE analyst_role;
CREATE ROLE data_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON organization_metadata TO analyst_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT analyst_role TO data_user;

INSERT INTO organization_metadata (org_name, region_code) VALUES ('Global Tech Solutions', 'US-WEST');

INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Human Resources', 150000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, dept_id, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 4, 75000);

INSERT INTO projects (project_name, priority_level, manager_id) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (project_name, priority_level, manager_id) VALUES ('Brand Refresh', 2, 3);
INSERT INTO projects (project_name, priority_level, manager_id) VALUES ('Internal Portal', 3, 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Server Setup', 1, 40);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 2, 80);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (2, 'Logo Design', 3, 20);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours) VALUES (3, 'UI Development', 2, 100);

INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 120);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (1, 2, 'Engineer', 160);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (2, 3, 'Designer', 40);
INSERT INTO project_assignments (project_id, emp_id, role_name, hours_allocated) VALUES (3, 2, 'Developer', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE organization_metadata ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET is_completed = TRUE WHERE priority_level > 3;
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';
UPDATE project_tasks SET status = 'IN_PROGRESS' WHERE estimated_hours > 50;
UPDATE organization_metadata SET fiscal_year = 2024;
UPDATE project_assignments SET start_date = CURRENT_DATE;
UPDATE employees SET phone_number = '555-0100' WHERE emp_id = 1;
UPDATE projects SET budget_limit = 100000.00 WHERE project_id = 1;
UPDATE departments SET location = 'Building A' WHERE dept_name = 'Engineering';
UPDATE employees SET address = '123 Main St' WHERE emp_id = 1;