DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;
DROP TABLE IF EXISTS company_locations;
DROP TABLE IF EXISTS system_audit_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS new_app_user;

CREATE TABLE company_locations (
    location_id INTEGER PRIMARY KEY,
    location_name TEXT NOT NULL,
    city TEXT NOT NULL,
    country TEXT NOT NULL,
    postal_code TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    location_id INTEGER REFERENCES company_locations(location_id),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES company_employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES company_employees(employee_id),
    due_date DATE,
    status TEXT
);

CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table TEXT,
    affected_record_id INTEGER,
    details TEXT
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER new_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON company_locations TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON company_locations TO analyst_role;
GRANT SELECT ON company_departments TO analyst_role;
GRANT SELECT ON company_employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_members TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO new_app_user;

INSERT INTO company_locations VALUES (1, 'Headquarters', 'Berlin', 'Germany', '10115', TRUE);
INSERT INTO company_locations VALUES (2, 'Branch Office', 'Paris', 'France', '75001', TRUE);
INSERT INTO company_departments VALUES (101, 'Engineering', 1, 500000.00, CURRENT_TIMESTAMP);
INSERT INTO company_departments VALUES (102, 'Sales', 2, 250000.00, CURRENT_TIMESTAMP);
INSERT INTO company_employees VALUES (1, 'Alice', 'Smith', 'alice@company.com', 101, '2020-01-01', 85000, 'Lead Engineer');
INSERT INTO company_employees VALUES (2, 'Bob', 'Jones', 'bob@company.com', 102, '2021-06-15', 60000, 'Account Manager');
INSERT INTO projects VALUES (10, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO project_members VALUES (1, 10, 1, 'Project Lead', CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1001, 10, 'Design architecture', 1, '2023-03-01', 'Completed');
INSERT INTO system_audit_logs (event_type, affected_table, affected_record_id, details) VALUES ('INSERT', 'projects', 10, 'Initialized new project');

ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE company_employees ADD COLUMN IF NOT EXISTS emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS budget_allocation INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_score INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS user_triggered TEXT;
ALTER TABLE company_locations ALTER COLUMN location_name SET DEFAULT 'Unknown';
ALTER TABLE company_departments ALTER COLUMN department_name SET DEFAULT 'General';
ALTER TABLE company_employees ALTER COLUMN job_title SET DEFAULT 'Staff';
ALTER TABLE projects ALTER COLUMN project_name SET DEFAULT 'Unnamed Project';
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE company_locations ALTER COLUMN city SET DEFAULT 'City';
ALTER TABLE company_departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE company_employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE system_audit_logs ALTER COLUMN event_type SET DEFAULT 'INFO';
ALTER TABLE company_locations ALTER COLUMN country SET DEFAULT 'N/A';
ALTER TABLE company_departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_members ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_DATE;
ALTER TABLE system_audit_logs ALTER COLUMN event_timestamp SET DEFAULT CURRENT_TIMESTAMP;