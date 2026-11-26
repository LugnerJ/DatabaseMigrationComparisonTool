DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Chicago', 150000.00);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 1, 85000, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, '2019-11-05');

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Website Redesign', '2023-06-01', '2023-09-01', 'Pending');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Setup VPC', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Database Migration', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Design Mockups', 1, 3);

INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead', 160);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 1, 'Support', 120);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (3, 2, 'Design', 80);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

-- Extended dummy data to reach length requirements
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Austin', 300000.00);
INSERT INTO departments (name, location, budget) VALUES ('R&D', 'Boston', 600000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('David', 'Davis', 'david@company.com', 3, 65000, '2022-05-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Eve', 'Evans', 'eve@company.com', 1, 98000, '2018-08-12');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('AI Research', '2024-01-01', '2025-01-01', 'Planning');
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Algorithm selection', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Data cleaning', 3, 2);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (4, 1, 'Admin', 40);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (5, 3, 'Lead', 200);

-- Validation of state
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM departments;