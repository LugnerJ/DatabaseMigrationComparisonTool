DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES employees(id),
    start_date DATE,
    end_date DATE,
    status TEXT,
    priority INTEGER,
    budget_allocated NUMERIC(15, 2)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    task_name TEXT NOT NULL,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    estimated_hours NUMERIC(5, 2)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_location TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN social_security_hash TEXT;
ALTER TABLE employees ADD COLUMN bank_account_iban TEXT;
ALTER TABLE employees ADD COLUMN tax_id TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN currency_code TEXT;
ALTER TABLE projects ADD COLUMN kpi_threshold NUMERIC(10, 4);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_id TEXT;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE projects ADD COLUMN security_protocol TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN building_name TEXT;
ALTER TABLE departments ADD COLUMN internal_phone_extension TEXT;
ALTER TABLE departments ADD COLUMN department_website TEXT;
ALTER TABLE departments ADD COLUMN reporting_line TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE departments ADD COLUMN support_email TEXT;
ALTER TABLE departments ADD COLUMN incident_response_email TEXT;
ALTER TABLE departments ADD COLUMN privacy_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id TEXT;
ALTER TABLE project_tasks ADD COLUMN code_review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_target TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_id TEXT;
ALTER TABLE project_tasks ADD COLUMN efficiency_metrics_id TEXT;