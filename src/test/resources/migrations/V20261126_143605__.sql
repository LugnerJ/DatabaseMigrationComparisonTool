DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice;
DROP ROLE IF EXISTS bob;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER alice WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice;
GRANT developer_role TO bob;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(id),
    priority SMALLINT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    completion_percentage SMALLINT DEFAULT 0
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    hours_allocated INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'London');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 85000, 'Senior Developer');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 95000, 'Engineering Manager');

INSERT INTO projects (name, start_date, end_date, status, manager_id, priority)
VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'in-progress', 2, 1);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, completion_percentage)
VALUES (1, 'Database Schema', 'Design the new database schema', 1, '2024-06-01', 50);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated)
VALUES (1, 1, 'Lead Architect', 400);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE tasks ALTER COLUMN completion_percentage SET DEFAULT 0;

INSERT INTO departments (name, budget, location) VALUES ('Sales', 150000, 'Paris');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000, 'Tokyo');
INSERT INTO departments (name, budget, location) VALUES ('Research', 450000, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Logistics', 200000, 'Chicago');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title)
VALUES (2, 'Alice', 'Wonder', 'alice@example.com', '2022-05-10', 70000, 'Marketer');

INSERT INTO projects (name, start_date, end_date, status, manager_id, priority)
VALUES ('Brand Campaign', '2024-02-01', '2024-08-01', 'planned', 2, 2);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, completion_percentage)
VALUES (2, 'Ad Creative', 'Create new visuals', 1, '2024-07-01', 10);

INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated)
VALUES (2, 2, 'Project Lead', 200);

-- Extended dummy data for length requirements
INSERT INTO departments (name, budget, location) VALUES ('Support', 120000, 'Dublin');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 500000, 'Geneva');
INSERT INTO departments (name, budget, location) VALUES ('Training', 80000, 'Madrid');
INSERT INTO departments (name, budget, location) VALUES ('IT', 600000, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('Security', 400000, 'DC');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Builder', 'bob@example.com', '2023-01-01', 60000, 'Junior Dev');
INSERT INTO projects (name, start_date, end_date, status, manager_id, priority) VALUES ('Security Audit', '2024-09-01', '2024-10-01', 'planned', 2, 3);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, completion_percentage) VALUES (1, 'Cleanup', 'Refactor code', 1, '2024-11-01', 0);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 'Developer', 50);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (3, 'Charlie', 'Day', 'charlie@example.com', '2023-02-01', 55000, 'Sales Rep');
INSERT INTO projects (name, start_date, end_date, status, manager_id, priority) VALUES ('Global Expansion', '2025-01-01', '2026-01-01', 'planned', 2, 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, completion_percentage) VALUES (2, 'Market Analysis', 'Review competitors', 3, '2024-05-01', 10);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (2, 3, 'Analyst', 100);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (4, 'Diana', 'Prince', 'diana@example.com', '2023-03-01', 120000, 'HR Manager');
INSERT INTO projects (name, start_date, end_date, status, manager_id, priority) VALUES ('New Hiring Flow', '2024-03-01', '2024-06-01', 'in-progress', 2, 2);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, completion_percentage) VALUES (3, 'Interview Setup', 'Prepare questions', 4, '2024-04-01', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, hours_allocated) VALUES (3, 4, 'Coordinator', 50);