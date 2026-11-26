DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS audit_trails;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS manager_user;
DROP USER IF EXISTS auditor_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    due_date DATE,
    status TEXT,
    hours_estimated INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    allocated_percentage INTEGER
);

CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name TEXT,
    operation TEXT,
    performed_by TEXT,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

CREATE TABLE project_logs (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    log_entry TEXT,
    log_level TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO auditor_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN;

INSERT INTO departments (name, code, budget, location) VALUES ('Engineering', 'ENG-001', 500000.00, 'Building A');
INSERT INTO departments (name, code, budget, location) VALUES ('Marketing', 'MKT-001', 250000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('John', 'Doe', 'j.doe@company.com', 1);
INSERT INTO employees (first_name, last_name, email, department_id) VALUES ('Jane', 'Smith', 'j.smith@company.com', 2);
INSERT INTO projects (title, description, priority, manager_id) VALUES ('Database Migration', 'Migrate to Postgres 16', 1, 1);
INSERT INTO tasks (project_id, assigned_to, title, status) VALUES (1, 2, 'Design Schema', 'In Progress');

INSERT INTO audit_trails (table_name, operation, performed_by, details) VALUES ('departments', 'INSERT', 'admin', 'Created Engineering Dept');
INSERT INTO audit_trails (table_name, operation, performed_by, details) VALUES ('projects', 'INSERT', 'admin', 'Started DB Migration');

INSERT INTO project_logs (project_id, log_entry, log_level) VALUES (1, 'Initial migration step completed', 'INFO');
INSERT INTO project_logs (project_id, log_entry, log_level) VALUES (1, 'Schema validation successful', 'INFO');

INSERT INTO project_assignments (project_id, employee_id, role, allocated_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, employee_id, role, allocated_percentage) VALUES (1, 2, 'Developer', 50);

ALTER TABLE employees ADD COLUMN slack_username TEXT;
ALTER TABLE employees ADD COLUMN github_username TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN estimated_finish_date DATE;
ALTER TABLE tasks ADD COLUMN actual_finish_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE departments ADD COLUMN region TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;

INSERT INTO audit_trails (table_name, operation, performed_by, details) VALUES ('employees', 'UPDATE', 'admin', 'Added social links');
INSERT INTO audit_trails (table_name, operation, performed_by, details) VALUES ('tasks', 'UPDATE', 'admin', 'Updated task estimation');

INSERT INTO project_logs (project_id, log_entry, log_level) VALUES (1, 'Resource allocation phase', 'DEBUG');
INSERT INTO project_logs (project_id, log_entry, log_level) VALUES (1, 'Project structure finalized', 'INFO');