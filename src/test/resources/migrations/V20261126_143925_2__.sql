DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_metadata (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    client_name VARCHAR(255),
    priority_level INTEGER,
    risk_assessment TEXT
);

CREATE TABLE employee_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(100),
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(500),
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE ON employees TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_metadata TO service_app;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT ON employee_assignments TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 5000000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 2000000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 1000000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 88000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-05', 75000);

INSERT INTO projects (title, start_date, end_date, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 'Planned');

INSERT INTO project_metadata (project_id, client_name, priority_level, risk_assessment) VALUES (1, 'TechCorp', 1, 'High complexity due to legacy systems');
INSERT INTO project_metadata (project_id, client_name, priority_level, risk_assessment) VALUES (2, 'GlobalMarket', 2, 'Low risk, standard rebranding effort');

INSERT INTO employee_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 1, 'Lead Architect', 40);
INSERT INTO employee_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 1, 'Developer', 35);
INSERT INTO employee_assignments (employee_id, project_id, role, hours_allocated) VALUES (3, 2, 'Campaign Manager', 20);

INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (1, 'Database Schema Design', 'Define normalized tables for new service', '2023-02-01', 1);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (1, 'API Implementation', 'Build REST endpoints', '2023-03-15', 2);
INSERT INTO project_tasks (project_id, task_name, description, due_date, assigned_to) VALUES (2, 'Logo Design', 'Finalize vector assets', '2023-07-01', 3);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);

UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;

UPDATE projects SET priority_score = 10 WHERE id = 1;
UPDATE projects SET priority_score = 5 WHERE id = 2;

UPDATE departments SET location = 'Building A' WHERE name = 'Engineering';
UPDATE departments SET location = 'Building B' WHERE name = 'Marketing';
UPDATE departments SET location = 'Building C' WHERE name = 'Human Resources';