DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS report_viewer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    start_time TIMESTAMP NOT NULL,
    end_time TIMESTAMP NOT NULL,
    description TEXT
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_entries TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON time_entries TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000, 'Chicago');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@example.com', '2020-01-15', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 105000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Brown', 'bob.brown@example.com', '2019-11-05', 85000);
INSERT INTO projects (name, description, start_date, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', '2023-01-01', 'in-progress');
INSERT INTO projects (name, description, start_date, status) VALUES ('Web Redesign', 'Refresh company portal UI', '2023-06-01', 'planned');
INSERT INTO tasks (project_id, title, assigned_to, deadline, complexity_score) VALUES (1, 'Database Schema Setup', 1, '2023-02-01', 5);
INSERT INTO tasks (project_id, title, assigned_to, deadline, complexity_score) VALUES (1, 'API Documentation', 2, '2023-03-01', 3);
INSERT INTO time_entries (task_id, employee_id, start_time, end_time, description) VALUES (1, 1, '2023-01-10 09:00:00', '2023-01-10 17:00:00', 'Initial schema work');
INSERT INTO time_entries (task_id, employee_id, start_time, end_time, description) VALUES (2, 2, '2023-02-15 10:00:00', '2023-02-15 14:00:00', 'Drafting docs');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Backend Developer');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(id);
ALTER TABLE tasks ADD COLUMN priority_level TEXT;
ALTER TABLE time_entries ADD COLUMN location_tracked TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN certification_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN created_by_user TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE time_entries ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE departments ADD COLUMN sector TEXT;
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER REFERENCES tasks(id);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE time_entries ADD COLUMN overtime_hours NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE time_entries ADD COLUMN approved_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN tax_code TEXT;
ALTER TABLE tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;