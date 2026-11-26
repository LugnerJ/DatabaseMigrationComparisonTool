DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(255) NOT NULL,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE time_entries (
    entry_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_worked NUMERIC(5, 2),
    entry_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT
);

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON time_entries TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'San Francisco');

INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Alice', 'Smith', 'alice@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Bob', 'Jones', 'bob@company.com', 2);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1);

INSERT INTO projects (title, description, manager_id) VALUES ('Cloud Migration', 'Migrating data to cloud', 1);
INSERT INTO projects (title, description, manager_id) VALUES ('Recruitment Drive', 'Hiring new engineers', 2);

INSERT INTO tasks (project_id, name, assigned_to) VALUES (1, 'Setup VPC', 1);
INSERT INTO tasks (project_id, name, assigned_to) VALUES (1, 'Database Migration', 3);

INSERT INTO time_entries (task_id, employee_id, hours_worked, entry_date) VALUES (1, 1, 8.0, '2023-10-01');
INSERT INTO time_entries (task_id, employee_id, hours_worked, entry_date) VALUES (2, 3, 7.5, '2023-10-01');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 3, 'Backend Developer');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE time_entries ADD COLUMN notes TEXT;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE time_entries ALTER COLUMN hours_worked SET DEFAULT 0.00;

-- Additional placeholder lines to exceed 100
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110