DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    hours_allocated INTEGER,
    role_title VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Chicago', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'San Francisco', 300000.00);

INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('John', 'Doe', 'j.doe@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Jane', 'Smith', 'jane.s@company.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Alice', 'Brown', 'a.brown@company.com', 75000, 2);
INSERT INTO employees (first_name, last_name, email, salary, dept_id) VALUES ('Bob', 'Wilson', 'b.wilson@company.com', 68000, 3);

INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Alpha Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level) VALUES ('Beta Launch', '2024-02-01', '2024-06-30', 2);

INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Database Schema Design', 1, '2023-03-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'API Documentation', 2, '2023-04-01');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Market Analysis', 3, '2024-03-01');

INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (1, 1, 160, 'Lead Developer');
INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (2, 1, 120, 'Senior Engineer');
INSERT INTO project_assignments (emp_id, project_id, hours_allocated, role_title) VALUES (3, 2, 80, 'Analyst');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(20);

UPDATE employees SET phone_number = '555-0101', address = '123 Pine St' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Maple St' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE emp_id = 4;

UPDATE projects SET status = 'In Progress' WHERE project_id = 1;
UPDATE projects SET status = 'Planning' WHERE project_id = 2;

-- Additional metadata columns for tracking changes
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'SAL-01' WHERE dept_id = 3;

UPDATE project_tasks SET priority_score = 10 WHERE task_id = 1;
UPDATE project_tasks SET priority_score = 8 WHERE task_id = 2;
UPDATE project_tasks SET priority_score = 5 WHERE task_id = 3;

-- Ensuring data integrity and organizational structure
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);

UPDATE departments SET manager_id = 1, division_name = 'Technology' WHERE dept_id = 1;
UPDATE departments SET manager_id = 3, division_name = 'Business' WHERE dept_id = 2;
UPDATE departments SET manager_id = 4, division_name = 'Business' WHERE dept_id = 3;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
UPDATE projects SET budget_estimate = 150000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 2;

-- Finalizing role permissions
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO analyst_user;