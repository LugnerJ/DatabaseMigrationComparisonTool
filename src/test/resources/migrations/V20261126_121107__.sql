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
    location TEXT,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name TEXT,
    headquarters_address TEXT,
    office_code VARCHAR(10)
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    phone_number VARCHAR(20),
    is_remote BOOLEAN,
    employment_status TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone VARCHAR(20),
    notes TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status TEXT,
    budget_allocated NUMERIC(15, 2),
    client_name TEXT,
    internal_ref_id VARCHAR(50),
    documentation_url TEXT,
    lead_employee_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to_id INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    status TEXT,
    priority TEXT
);
CREATE TABLE time_entries (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    work_date DATE,
    hours_worked NUMERIC(5, 2),
    description TEXT,
    approval_status TEXT,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_assigned TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON time_entries TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON time_entries TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO departments (name, location, budget_limit, office_code) VALUES ('Engineering', 'New York', 500000.00, 'ENG-01');
INSERT INTO departments (name, location, budget_limit, office_code) VALUES ('Marketing', 'San Francisco', 250000.00, 'MKT-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 92000.00);
INSERT INTO projects (name, status, budget_allocated) VALUES ('Migration Project', 'In Progress', 100000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Schema Design', 'Done');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Data Migration', 'In Progress');
INSERT INTO time_entries (task_id, employee_id, work_date, hours_worked) VALUES (1, 1, CURRENT_DATE, 8.0);
INSERT INTO time_entries (task_id, employee_id, work_date, hours_worked) VALUES (2, 2, CURRENT_DATE, 4.5);
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 1, 'Architect');
INSERT INTO project_assignments (project_id, employee_id, role_assigned) VALUES (1, 2, 'Developer');
ALTER TABLE departments ADD COLUMN internal_tags TEXT[];
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN seniority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE time_entries ADD COLUMN location_tracked TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE departments ADD COLUMN tier_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
ALTER TABLE departments ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN department_history TEXT;
ALTER TABLE tasks ADD COLUMN category TEXT;
ALTER TABLE time_entries ADD COLUMN device_type TEXT;
ALTER TABLE project_assignments ADD COLUMN participation_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN security_clearance TEXT;
ALTER TABLE projects ADD COLUMN project_manager TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE time_entries ADD COLUMN remote_ip TEXT;
ALTER TABLE project_assignments ADD COLUMN status_log TEXT;
ALTER TABLE departments ADD COLUMN organization_unit TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employees ADD COLUMN spouse_name TEXT;
ALTER TABLE tasks ADD COLUMN blocker_note TEXT;
ALTER TABLE time_entries ADD COLUMN quality_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN feedback_summary TEXT;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN social_security_fragment VARCHAR(4);
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE time_entries ADD COLUMN work_type TEXT;
ALTER TABLE project_assignments ADD COLUMN bonus_earned NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_contact_email TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE time_entries ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN exit_interview_notes TEXT;