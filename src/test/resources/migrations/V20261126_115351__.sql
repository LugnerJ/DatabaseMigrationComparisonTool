DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS staff_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status TEXT
);

CREATE ROLE manager_role;
CREATE ROLE staff_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO staff_role;
GRANT SELECT ON employees TO staff_role;
GRANT SELECT ON projects TO staff_role;

GRANT manager_role TO alice_user;
GRANT staff_role TO bob_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'London');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Berlin');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000.00, 'Tokyo');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@example.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@example.com', 1, 105000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Mike', 'Brown', 'mike.brown@example.com', 2, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Sarah', 'Davis', 'sarah.davis@example.com', 3, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Chris', 'Wilson', 'chris.wilson@example.com', 4, 75000);

INSERT INTO projects (title, description, start_date, end_date, manager_id, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority) VALUES ('Brand Refresh', 'Update corporate logo and site', '2023-03-01', '2023-09-30', 3, 2);

INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 3, 'Content Lead');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status) VALUES (1, 'Assessment', 1, '2023-02-15', 'Completed');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status) VALUES (1, 'Migration', 2, '2023-06-01', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status) VALUES (2, 'Design Draft', 3, '2023-04-01', 'Pending');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET priority = priority + 1 WHERE end_date < '2024-01-01';
UPDATE project_tasks SET status = 'Blocked' WHERE due_date < CURRENT_DATE AND status = 'In Progress';
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET is_active = FALSE WHERE id = 5;

CREATE TABLE audit_log (
    id SERIAL PRIMARY KEY,
    action_type TEXT,
    table_name TEXT,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_config (
    key TEXT PRIMARY KEY,
    value TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO system_config (key, value) VALUES ('env', 'production');
INSERT INTO system_config (key, value) VALUES ('version', '1.0.0');
INSERT INTO system_config (key, value) VALUES ('max_connections', '100');
INSERT INTO system_config (key, value) VALUES ('timezone', 'UTC');
INSERT INTO system_config (key, value) VALUES ('maintenance_mode', 'false');

ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN last_name TO surname;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;
ALTER TABLE project_members RENAME COLUMN role_name TO project_role;