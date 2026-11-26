DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS employee_role;
DROP ROLE IF EXISTS jdoe_user;

CREATE ROLE manager_role;
CREATE ROLE employee_role;
CREATE ROLE jdoe_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT employee_role TO jdoe_user;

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
    hire_date DATE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(emp_id),
    completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON departments TO employee_role;
GRANT SELECT, INSERT, UPDATE ON employees TO employee_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON project_members TO employee_role;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Chicago', 300000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Austin', 150000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Operations', 'Seattle', 400000);

INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('John', 'Doe', 'jdoe@example.com', '2020-01-15', 1, 85000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Jane', 'Smith', 'jsmith@example.com', '2019-05-20', 1, 95000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Alice', 'Johnson', 'ajohnson@example.com', '2021-03-10', 2, 75000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Bob', 'Brown', 'bbrown@example.com', '2022-07-01', 3, 65000);
INSERT INTO employees (first_name, last_name, email, hire_date, dept_id, salary) VALUES ('Charlie', 'Davis', 'cdavis@example.com', '2023-02-15', 4, 70000);

INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Alpha', '2024-01-01', '2024-12-31', 100000, 'Active', 1);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Beta', '2024-03-01', '2025-03-01', 150000, 'Planning', 2);
INSERT INTO projects (project_name, start_date, end_date, budget_allocated, status, manager_id) VALUES ('Gamma', '2024-06-01', '2024-09-01', 50000, 'On Hold', 3);

INSERT INTO project_tasks (project_id, task_name, description, priority, deadline, assigned_to) VALUES (1, 'Database Migration', 'Migrate production data', 1, '2024-05-01', 1);
INSERT INTO project_tasks (project_id, task_name, description, priority, deadline, assigned_to) VALUES (1, 'API Design', 'Define endpoints', 2, '2024-06-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, priority, deadline, assigned_to) VALUES (2, 'Market Research', 'Competitor analysis', 1, '2024-07-01', 3);
INSERT INTO project_tasks (project_id, task_name, description, priority, deadline, assigned_to) VALUES (3, 'Campaign Launch', 'Setup ad accounts', 3, '2024-08-01', 4);
INSERT INTO project_tasks (project_id, task_name, description, priority, deadline, assigned_to) VALUES (3, 'Feedback Collection', 'Conduct surveys', 2, '2024-09-01', 5);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);

UPDATE employees SET phone_number = '555-0101', address = '123 Maple St' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103', address = '789 Pine St' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104', address = '321 Elm St' WHERE emp_id = 4;
UPDATE employees SET phone_number = '555-0105', address = '654 Birch St' WHERE emp_id = 5;

UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 3;

UPDATE departments SET contact_email = 'eng@corp.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'mkt@corp.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'sales@corp.com' WHERE dept_id = 3;
UPDATE departments SET contact_email = 'hr@corp.com' WHERE dept_id = 4;
UPDATE departments SET contact_email = 'ops@corp.com' WHERE dept_id = 5;

SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'Active';
SELECT * FROM project_tasks WHERE priority = 1;
SELECT * FROM departments WHERE budget > 200000;

COMMIT;