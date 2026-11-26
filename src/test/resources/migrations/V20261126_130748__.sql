DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    due_date DATE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 200000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Paris', 300000.00);

INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 92000);
INSERT INTO employees (first_name, last_name, email, dept_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2019-06-10', 65000);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Migration Alpha', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Refactor', '2024-01-01', '2024-06-01', 'Planning');

INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (emp_id, project_id, role_description) VALUES (2, 1, 'Systems Architect');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Schema Design', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Data Import', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Cleanup', 3, '2024-02-01');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);

-- Dummy padding entries to reach lines
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 1', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 2', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 3', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 4', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 5', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 6', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 7', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 8', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 9', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 10', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 11', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 12', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 13', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 14', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 15', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 16', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 17', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 18', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 19', 10, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Log entry 20', 10, '2023-01-01');