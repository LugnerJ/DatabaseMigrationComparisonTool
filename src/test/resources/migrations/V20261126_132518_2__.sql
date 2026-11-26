DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS company_metadata;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE company_metadata (
    id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    founded_year INTEGER,
    registration_number TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier TEXT,
    headquarters_address TEXT,
    compliance_status TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT UNIQUE NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title TEXT,
    performance_score INTEGER,
    contract_type TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status TEXT DEFAULT 'planned',
    total_estimated_hours INTEGER,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_index INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT SELECT ON projects TO intern_user;
GRANT SELECT ON project_tasks TO intern_user;

INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-20', 65000, 1, 'Junior Developer');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status, total_estimated_hours, priority_level) VALUES ('Alpha', '2023-01-01', '2023-12-31', 1, 'active', 1000, 1);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, complexity_index) VALUES (1, 'Database Schema', 'Design phase', 1, '2023-02-01', 5);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, complexity_index) VALUES (1, 'API Setup', 'Backend implementation', 2, '2023-03-01', 3);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, complexity_index) VALUES (1, 'Documentation', 'Technical writing', 2, '2023-04-01', 2);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, complexity_index) VALUES (1, 'Review', 'Quality audit', 1, '2023-05-01', 4);
INSERT INTO company_metadata (company_name, founded_year, registration_number, tax_identifier, headquarters_address, compliance_status) VALUES ('Tech Corp', 1995, 'REG-12345', 'TAX-999', '123 Tech Lane', 'Certified');

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN personal_phone TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN project_budget_cap INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_man_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE company_metadata ADD COLUMN contact_email TEXT;
ALTER TABLE company_metadata ADD COLUMN contact_phone TEXT;
ALTER TABLE company_metadata ADD COLUMN website_url TEXT;
ALTER TABLE company_metadata ADD COLUMN legal_representative TEXT;
ALTER TABLE company_metadata ADD COLUMN bank_account_number TEXT;
ALTER TABLE company_metadata ADD COLUMN swift_code TEXT;
ALTER TABLE company_metadata ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE company_metadata ADD COLUMN region_code TEXT;
ALTER TABLE company_metadata ADD COLUMN data_privacy_officer TEXT;
ALTER TABLE company_metadata ADD COLUMN audit_log_retention_days INTEGER;
ALTER TABLE project_members ADD COLUMN allocated_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE project_members ADD COLUMN emergency_access_granted BOOLEAN;
ALTER TABLE project_members ADD COLUMN clearance_token TEXT;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_working_hours TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN travel_allowance_limit INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_manager INTEGER;
ALTER TABLE employees ADD COLUMN employee_status_code TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN social_security_fragment TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id TEXT;
ALTER TABLE departments ADD COLUMN secondary_location TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE departments ADD COLUMN audit_code TEXT;
ALTER TABLE departments ADD COLUMN performance_target_percent INTEGER;
ALTER TABLE departments ADD COLUMN slack_channel_id TEXT;
ALTER TABLE departments ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_email TEXT;
ALTER TABLE projects ADD COLUMN secondary_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key TEXT;
ALTER TABLE projects ADD COLUMN wiki_link TEXT;
ALTER TABLE projects ADD COLUMN archived_date DATE;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER