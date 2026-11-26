DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    effort_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000, 'Boston');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 'Lead Developer', 120000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 'Junior Developer', 80000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 'Manager', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (3, 'David', 'Davis', 'david@company.com', '2022-07-10', 'Sales Rep', 70000);

INSERT INTO projects (department_id, title, description, start_date, priority) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 1);
INSERT INTO projects (department_id, title, description, start_date, priority) VALUES (2, 'Campaign 2024', 'Q1 Marketing Campaign', '2023-12-01', 2);
INSERT INTO projects (department_id, title, description, start_date, priority) VALUES (3, 'CRM Update', 'Upgrade legacy CRM software', '2024-02-15', 3);

INSERT INTO project_tasks (project_id, title, due_date, assigned_to, status, effort_hours) VALUES (1, 'Architecture Design', '2023-02-01', 1, 'Completed', 40);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, status, effort_hours) VALUES (1, 'Data Backup', '2023-03-01', 2, 'In Progress', 20);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, status, effort_hours) VALUES (2, 'Email Templates', '2024-01-15', 3, 'Pending', 15);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, status, effort_hours) VALUES (3, 'API Integration', '2024-04-01', 1, 'Pending', 50);

INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 1, 'Consultant');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocation INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary TYPE INTEGER;

-- Ensure internal logic consistency
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET budget_allocation = 50000 WHERE project_id = 1;
UPDATE departments SET internal_code = 'ENG001' WHERE department_id = 1;
UPDATE project_tasks SET priority_level = 'HIGH' WHERE task_id = 1;

-- Verification of objects
SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;