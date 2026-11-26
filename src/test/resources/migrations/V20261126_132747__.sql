DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS staff_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE staff_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT ON tasks TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 200000);
INSERT INTO departments (name, location, budget) VALUES ('Human Resources', 'Building C', 150000);
INSERT INTO departments (name, location, budget) VALUES ('Sales', 'Building D', 300000);
INSERT INTO departments (name, location, budget) VALUES ('Operations', 'Building E', 400000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@company.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@company.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@company.com', 2, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@company.com', 3, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', 4, 70000);

INSERT INTO projects (title, description, priority_level, manager_id) VALUES ('Database Migration', 'Migrate to Postgres 16', 1, 1);
INSERT INTO projects (title, description, priority_level, manager_id) VALUES ('UI Refresh', 'Update dashboard components', 2, 2);
INSERT INTO projects (title, description, priority_level, manager_id) VALUES ('Cloud Infrastructure', 'Setup AWS env', 1, 1);
INSERT INTO projects (title, description, priority_level, manager_id) VALUES ('Market Outreach', 'Global campaign', 3, 3);
INSERT INTO projects (title, description, priority_level, manager_id) VALUES ('Audit Compliance', 'Review fiscal data', 2, 4);

INSERT INTO tasks (project_id, title, details) VALUES (1, 'Schema Creation', 'Define core tables');
INSERT INTO tasks (project_id, title, details) VALUES (1, 'User Setup', 'Define RLS and Roles');
INSERT INTO tasks (project_id, title, details) VALUES (2, 'Design Mockups', 'Sketch new UI flow');
INSERT INTO tasks (project_id, title, details) VALUES (3, 'VPC Config', 'Set up networking');
INSERT INTO tasks (project_id, title, details) VALUES (4, 'Ad Copywriting', 'Prepare newsletter');
INSERT INTO tasks (project_id, title, details) VALUES (5, 'Document Gathering', 'Collect invoices');
INSERT INTO tasks (project_id, title, details) VALUES (1, 'Testing', 'Run unit tests');
INSERT INTO tasks (project_id, title, details) VALUES (2, 'Frontend Dev', 'Implement React views');
INSERT INTO tasks (project_id, title, details) VALUES (3, 'Deploy', 'Push to dev env');
INSERT INTO tasks (project_id, title, details) VALUES (5, 'Submission', 'Send to regulators');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN home_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN cost_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(department_id);
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN est_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

UPDATE employees SET middle_name = 'Middle', preferred_name = 'J' WHERE employee_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 1;
UPDATE tasks SET est_hours = 5.5 WHERE task_id = 1;
UPDATE departments SET phone_extension = '101' WHERE department_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 2, 'UI Designer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (3, 3, 'Cloud Admin');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (4, 4, 'HR Liaison');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (5, 5, 'Sales Auditor');