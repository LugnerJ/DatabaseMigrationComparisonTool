DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS auditor;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    job_title TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    notes TEXT
);
INSERT INTO departments (department_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (department_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000, 1, 'Junior Developer');
INSERT INTO projects (project_name, start_date, end_date, status, manager_id, priority, description) VALUES ('Website Redesign', '2023-06-01', '2023-12-31', 'active', 1, 1, 'Complete overhaul of the main web presence.');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completed, estimated_hours, notes) VALUES (1, 'Design UI Mockups', 1, '2023-07-15', TRUE, 40, 'Using Figma.');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, completed, estimated_hours, notes) VALUES (1, 'Database Migration', 2, '2023-08-01', FALSE, 60, 'Migrating to PostgreSQL 16.');
GRANT SELECT ON departments TO auditor;
GRANT SELECT ON employees TO auditor;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_room INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN last_login_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN regional_code TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE departments ADD COLUMN audit_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_client_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE employees ADD COLUMN certification_id TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_score NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN building_id INTEGER;
ALTER TABLE projects ADD COLUMN project_type_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN access_key_id TEXT;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE projects ADD COLUMN governance_level TEXT;
ALTER TABLE project_tasks ADD COLUMN label_color_code TEXT;
ALTER TABLE employees ADD COLUMN shift_pattern TEXT;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE departments ADD COLUMN slack_channel_id TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN last_updated_by TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE departments ADD COLUMN manager_email TEXT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN access_policy_id TEXT;
ALTER TABLE projects ADD COLUMN regulatory_body TEXT;
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN contract_type TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN file_attachment_url TEXT;
ALTER TABLE employees ADD COLUMN social_security_number_mask TEXT;
ALTER TABLE departments ADD COLUMN budget_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code TEXT;
ALTER TABLE employees ADD COLUMN badge_number TEXT;
ALTER TABLE departments ADD COLUMN region_name TEXT;
ALTER TABLE projects ADD COLUMN phase_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_type TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN ticket_number TEXT;
ALTER TABLE employees ADD COLUMN home_address_text TEXT;
ALTER TABLE departments ADD COLUMN vendor_id TEXT;
ALTER TABLE projects ADD COLUMN operational_mode TEXT;
ALTER TABLE project_tasks ADD COLUMN tag_list TEXT;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN team_capacity_requirement INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_status TEXT;
ALTER TABLE departments ADD COLUMN legacy_system_id TEXT;
ALTER TABLE projects ADD COLUMN resource_management_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_variance_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN skills_inventory_json_blob_placeholder TEXT;
ALTER TABLE departments ADD COLUMN security_zone_id TEXT;
ALTER TABLE projects ADD COLUMN infrastructure_requirement_desc TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_ref_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone_number TEXT;
ALTER TABLE departments ADD COLUMN conference_room_id TEXT;
ALTER TABLE projects ADD COLUMN phase_transition_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE employees ADD COLUMN biometric_id_reference TEXT;
ALTER TABLE departments ADD COLUMN energy_consumption_data_id TEXT;
ALTER TABLE projects ADD COLUMN project_owner_name TEXT;
ALTER TABLE project_tasks ADD COLUMN execution_environment_tag TEXT;
ALTER TABLE employees ADD COLUMN payroll_bank_account_hash TEXT;
ALTER TABLE departments ADD COLUMN climate_control_settings_id TEXT;
ALTER TABLE projects ADD COLUMN communication_protocol_type TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP