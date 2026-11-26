DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS employee_credentials;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES company_departments(department_id),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_credentials (
    credential_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES company_departments(department_id),
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT DEFAULT 'pending'
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    event_type TEXT,
    target_table TEXT,
    record_id INTEGER,
    performed_by TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON company_departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT, INSERT ON audit_logs TO analyst_user;
GRANT manager_role TO analyst_user;
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building B', 150000.00);
INSERT INTO company_departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building C', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob.johnson@company.com', 1, '2021-03-22');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date) VALUES ('Charlie', 'Davis', 'charlie.davis@company.com', 2, '2019-11-01');
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Database Migration', '2023-06-01', 1, 5);
INSERT INTO projects (project_name, start_date, department_id, priority_level) VALUES ('Cloud Integration', '2023-08-15', 1, 4);
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Refactor legacy tables', 1, '2023-12-31 23:59:59');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (1, 'Update indexes', 2, '2023-12-31 23:59:59');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Review API specs', 1, '2024-01-15 17:00:00');
INSERT INTO project_tasks (project_id, task_description, assigned_to, due_date) VALUES (2, 'Setup test environment', 2, '2024-02-01 17:00:00');
INSERT INTO audit_logs (event_type, target_table, record_id, performed_by) VALUES ('INSERT', 'employees', 1, 'admin');
INSERT INTO audit_logs (event_type, target_table, record_id, performed_by) VALUES ('INSERT', 'employees', 2, 'admin');
INSERT INTO audit_logs (event_type, target_table, record_id, performed_by) VALUES ('INSERT', 'projects', 1, 'manager');
INSERT INTO audit_logs (event_type, target_table, record_id, performed_by) VALUES ('INSERT', 'projects', 2, 'manager');
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN manager_name TEXT;
ALTER TABLE project_tasks ADD COLUMN priority TEXT;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 1;
ALTER TABLE audit_logs ALTER COLUMN event_timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE company_departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE employee_credentials ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE projects RENAME COLUMN priority_level TO impact_score;
ALTER TABLE employees RENAME TO staff_directory;
ALTER TABLE staff_directory RENAME TO employees;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN regional_code TEXT;
ALTER TABLE employee_credentials ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_source TEXT;
ALTER TABLE projects ADD COLUMN primary_technology TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE company_departments ADD COLUMN head_of_department TEXT;
ALTER TABLE employee_credentials ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN dependencies_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE company_departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE audit_logs ADD COLUMN error_code TEXT;
ALTER TABLE projects ADD COLUMN deployment_status TEXT;
ALTER TABLE employees ADD COLUMN work_cell_phone TEXT;
ALTER TABLE project_tasks ADD COLUMN qc_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_credentials ADD COLUMN password_history TEXT;
ALTER TABLE projects ADD COLUMN project_charter_url TEXT;
ALTER TABLE company_departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE audit_logs ADD COLUMN application_version TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN external_client_name TEXT;
ALTER TABLE employee_credentials ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE company_departments ADD COLUMN fiscal_year_end DATE;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE projects ADD COLUMN sustainability_impact TEXT;
ALTER TABLE employees ADD COLUMN nationality TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_notes TEXT;
ALTER TABLE company_departments ADD COLUMN communication_channel TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_proficiencies TEXT;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_summary TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_departments ADD COLUMN printer_ip_address TEXT;
ALTER TABLE audit_logs ADD COLUMN execution_time_ms INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE company_departments ADD COLUMN emergency_contact_info TEXT;
ALTER TABLE audit_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN completion_notes TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_tasks ADD COLUMN client_feedback_score INTEGER;
ALTER TABLE company_departments ADD COLUMN room_number TEXT;
ALTER TABLE audit_logs ADD COLUMN access_method TEXT;
ALTER TABLE projects ADD COLUMN kpi_metric_target TEXT;
ALTER TABLE employees ADD COLUMN social_handle TEXT;
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_departments ADD COLUMN ventilation_code TEXT;
ALTER TABLE audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE projects ADD COLUMN is_open_source BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_cubicle_id TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_end_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE company_departments ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE audit_logs ADD COLUMN cluster_node_id TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE employees ADD COLUMN badge_access_id TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_wiki_url TEXT;
ALTER TABLE audit_logs ADD COLUMN log_level TEXT;
ALTER TABLE projects ADD COLUMN internal_project_code TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id TEXT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_status TEXT;
ALTER TABLE company_departments ADD COLUMN equipment_inventory_count INTEGER;
ALTER TABLE audit_logs ADD COLUMN transaction_status TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_requirement TEXT;
ALTER TABLE employees ADD COLUMN fitness_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN secondary_assignee_id INTEGER;
ALTER TABLE company_departments ADD COLUMN security_zone_id TEXT;
ALTER TABLE audit_logs ADD COLUMN migration_status TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_id TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE project_tasks ADD COLUMN version_tag TEXT;
ALTER TABLE company_departments ADD COLUMN public_facing_contact TEXT;
ALTER TABLE audit_logs ADD COLUMN system_module_id TEXT;