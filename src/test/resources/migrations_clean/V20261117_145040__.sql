DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(200),
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE junior_dev;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

GRANT manager_role TO alice_user;
GRANT junior_dev TO bob_user;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 95000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 65000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 75000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Prince', 'diana@company.com', 120000.00);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Edward', 'Norton', 'edward@company.com', 80000.00);

INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Engineering', 'Building A', 5000000.00, 1);
INSERT INTO departments (dept_name, location, budget, manager_id) VALUES ('Human Resources', 'Building B', 200000.00, 4);

INSERT INTO projects (project_name, start_date, end_date, dept_id, status) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, dept_id, status) VALUES ('Performance Tuning', '2023-06-01', '2023-09-01', 1, 'Planning');

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 3, 'QA');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 5, 'Analyst');

INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, due_date) VALUES (1, 'Schema Design', 'Design the new database schema', 1, 1, '2023-02-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, due_date) VALUES (1, 'Data Import', 'Script for data migration', 2, 2, '2023-03-01');
INSERT INTO project_tasks (project_id, task_name, description, priority, assigned_to, due_date) VALUES (1, 'Testing', 'Run unit tests', 1, 3, '2023-04-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN first_name SET DATA TYPE VARCHAR(150);
ALTER TABLE departments RENAME COLUMN location TO office_location;

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 2;

-- Additional structural adjustments
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

-- Final cleanup of column names and types
ALTER TABLE employees RENAME COLUMN middle_name TO middle_initial;
ALTER TABLE employees ALTER COLUMN middle_initial SET DATA TYPE CHAR(1);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

-- Verification of state through dummy data population
INSERT INTO employees (first_name, last_name, email, salary, middle_initial) VALUES ('Frank', 'Castle', 'frank@company.com', 90000.00, 'T');
INSERT INTO projects (project_name, start_date, dept_id, status, internal_code) VALUES ('Legacy Cleanup', '2023-08-01', 1, 'Planning', 'LC-001');