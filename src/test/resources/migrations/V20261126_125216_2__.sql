DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50),
    job_title VARCHAR(100)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    role_description TEXT,
    start_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('HR', 150000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Seattle');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Senior Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000, 'Marketer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', 3, 65000, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Eve', 'Wilson', 'eve@company.com', 4, 60000, 'HR Specialist');

INSERT INTO tasks (title, description, priority, status) VALUES ('Database Migration', 'Migrate production database', 1, 'In Progress');
INSERT INTO tasks (title, description, priority, status) VALUES ('UI Design', 'Redesign homepage', 2, 'Pending');
INSERT INTO tasks (title, description, priority, status) VALUES ('Security Audit', 'Review firewall rules', 1, 'Not Started');
INSERT INTO tasks (title, description, priority, status) VALUES ('Q3 Report', 'Draft fiscal report', 3, 'In Progress');
INSERT INTO tasks (title, description, priority, status) VALUES ('Office Event', 'Plan annual gala', 4, 'Planning');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ALTER COLUMN location SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'Active';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE project_assignments ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE departments RENAME COLUMN name TO dept_name;
ALTER TABLE employees RENAME COLUMN job_title TO role_name;
ALTER TABLE tasks RENAME COLUMN title TO task_name;
ALTER TABLE project_assignments RENAME COLUMN role_description TO task_summary;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN is_active SET NOT NULL;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN client_id INTEGER;
ALTER TABLE departments ALTER COLUMN active_flag SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE tasks ALTER COLUMN complexity_level SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN estimated_hours SET DEFAULT 40;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE project_assignments RENAME TO assignment_logs;
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE staff_members ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE assignment_logs ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE company_departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE assignment_logs ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN office_hours VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE assignment_logs ADD COLUMN internal_note TEXT;
ALTER TABLE company_departments ADD COLUMN web_url VARCHAR(255);
ALTER TABLE staff_members ADD COLUMN current_shift VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(10);
ALTER TABLE assignment_logs ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN capacity INTEGER;
ALTER TABLE staff_members ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE assignment_logs ADD COLUMN completion_percentage INTEGER;
ALTER TABLE company_departments ADD COLUMN building_number INTEGER;
ALTER TABLE staff_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN archival_date DATE;
ALTER TABLE assignment_logs ADD COLUMN supervisor_comment TEXT;
ALTER TABLE company_departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE staff_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE assignment_logs ADD COLUMN team_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN vendor_contact VARCHAR(255);
ALTER TABLE staff_members ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE assignment_logs ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN floor_level INTEGER;
ALTER TABLE staff_members ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE assignment_logs ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE company_departments ADD COLUMN access_key VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE assignment_logs ADD COLUMN reporting_period VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN safety_code VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN education_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE assignment_logs ADD COLUMN contract_type VARCHAR(50)