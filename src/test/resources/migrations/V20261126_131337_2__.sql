DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(100),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    work_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;

GRANT manager_role TO project_admin;
GRANT analyst_role TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 2500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 1000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 3000000.00);
INSERT INTO departments (name, location, budget) VALUES ('Research', 'Boston', 4500000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 95000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Bob', 'Johnson', 'bob@example.com', 1, '2021-03-22', 85000.00, 'Software Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2019-07-10', 70000.00, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Diana', 'Prince', 'diana@example.com', 5, '2022-05-01', 110000.00, 'Researcher');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Edward', 'Norton', 'ed@example.com', 4, '2018-11-30', 75000.00, 'Sales Rep');

INSERT INTO projects (title, description, start_date, end_date, priority_level, status, manager_id) VALUES ('Alpha Project', 'Core platform upgrade', '2023-01-01', '2023-12-31', 1, 'In Progress', 1);
INSERT INTO projects (title, description, start_date, end_date, priority_level, status, manager_id) VALUES ('Beta Project', 'Market expansion', '2023-02-15', '2023-08-30', 2, 'Planning', 3);
INSERT INTO projects (title, description, start_date, end_date, priority_level, status, manager_id) VALUES ('Gamma Project', 'Research AI modules', '2023-04-10', '2024-04-10', 1, 'In Progress', 4);

INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (1, 'Database Schema', 'Optimize indexes', '2023-03-01', 2, 40, 35);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (1, 'API Design', 'Define endpoints', '2023-04-01', 1, 60, 55);
INSERT INTO project_tasks (project_id, title, description, due_date, assigned_to, estimated_hours, actual_hours) VALUES (3, 'AI Training', 'Run model training', '2023-09-01', 4, 200, 150);

INSERT INTO project_assignments (project_id, employee_id, role_name, work_percentage) VALUES (1, 1, 'Lead Architect', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, work_percentage) VALUES (1, 2, 'Backend Dev', 100);
INSERT INTO project_assignments (project_id, employee_id, role_name, work_percentage) VALUES (2, 3, 'Project Lead', 50);
INSERT INTO project_assignments (project_id, employee_id, role_name, work_percentage) VALUES (3, 4, 'Principal Researcher', 100);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN currency VARCHAR(10) DEFAULT 'USD';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_high_priority BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;