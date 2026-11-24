DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(id)
);

CREATE ROLE analyst_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO analyst_user;

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000);

INSERT INTO projects (project_name, deadline, department_id) VALUES ('System Migration', '2025-12-31', 1);
INSERT INTO projects (project_name, deadline, department_id) VALUES ('Brand Refresh', '2025-06-30', 2);

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Database Schema Refactor', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'API Documentation', 2, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Social Media Campaign', 1, 3);

ALTER TABLE employees ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

INSERT INTO departments (name, budget, office_location) VALUES ('Legal', 300000.00, 'New York');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Dana', 'White', 'dana@company.com', 65000, '2023-01-15');
INSERT INTO projects (project_name, deadline, department_id, priority_level) VALUES ('Policy Update', '2025-03-01', 3, 'high');

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Marketing';

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Graphic Design', 3, 3);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) VALUES (3, 'Compliance Review', 1, 4);

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type) VALUES ('MIGRATION_COMPLETED');

INSERT INTO departments (name, budget, office_location) VALUES ('Finance', 700000.00, 'Chicago');
INSERT INTO departments (name, budget, office_location) VALUES ('Sales', 400000.00, 'San Francisco');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (5, 'Eve', 'Adams', 'eve@company.com', 120000, '2022-11-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (6, 'Frank', 'Wright', 'frank@company.com', 95000, '2024-02-20');

GRANT ALL PRIVILEGES ON audit_log TO analyst_role;

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';

UPDATE projects SET status = 'active' WHERE id IN (1, 2);

INSERT INTO audit_log (action_type) VALUES ('SCHEMA_FINALIZED');

-- Finalizing database operations
COMMIT;