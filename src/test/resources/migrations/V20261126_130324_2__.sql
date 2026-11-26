DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS system_logs;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    founded_date DATE,
    registration_number TEXT UNIQUE,
    tax_identifier TEXT UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    budget_allocation NUMERIC(15, 2),
    location_city TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status TEXT DEFAULT 'planned',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    full_name TEXT,
    date_joined DATE,
    last_login TIMESTAMP,
    is_locked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    bio TEXT,
    profile_picture_url TEXT,
    preferences_data TEXT,
    notification_enabled BOOLEAN DEFAULT TRUE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_assigned TEXT,
    joined_on DATE DEFAULT CURRENT_DATE,
    contribution_score INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    task_title TEXT NOT NULL,
    estimated_hours INTEGER,
    completed_at TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_level TEXT,
    event_message TEXT,
    source_component TEXT,
    user_id INTEGER,
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO manager_role;
GRANT SELECT, INSERT, UPDATE ON company_departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON application_users TO manager_role;

GRANT SELECT ON companies TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON system_logs TO analyst_user;

ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN risk_factor INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_reviewed_by TEXT;
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_periodicity_months INTEGER;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE projects ADD COLUMN resource_group TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN owner_team_name TEXT;
ALTER TABLE projects ADD COLUMN secondary_contact TEXT;
ALTER TABLE projects ADD COLUMN escalation_email TEXT;
ALTER TABLE projects ADD COLUMN maintenance_status TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_retention_policy TEXT;

ALTER TABLE application_users ADD COLUMN phone_number TEXT;
ALTER TABLE application_users ADD COLUMN address_line1 TEXT;
ALTER TABLE application_users ADD COLUMN address_line2 TEXT;
ALTER TABLE application_users ADD COLUMN city TEXT;
ALTER TABLE application_users ADD COLUMN postal_code TEXT;
ALTER TABLE application_users ADD COLUMN country TEXT;
ALTER TABLE application_users ADD COLUMN employee_id TEXT;
ALTER TABLE application_users ADD COLUMN department_code TEXT;
ALTER TABLE application_users ADD COLUMN job_title TEXT;
ALTER TABLE application_users ADD COLUMN reports_to_user_id INTEGER;
ALTER TABLE application_users ADD COLUMN salary_grade INTEGER;
ALTER TABLE application_users ADD COLUMN contract_type TEXT;
ALTER TABLE application_users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE application_users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE application_users ADD COLUMN preferred_language TEXT;
ALTER TABLE application_users ADD COLUMN time_zone TEXT;
ALTER TABLE application_users ADD COLUMN account_expiry_date DATE;

ALTER TABLE company_departments ADD COLUMN manager_name TEXT;
ALTER TABLE company_departments ADD COLUMN office_building TEXT;
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_extension TEXT;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE company_departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE company_departments ADD COLUMN shift_pattern TEXT;
ALTER TABLE company_departments ADD COLUMN primary_software_stack TEXT;
ALTER TABLE company_departments ADD COLUMN equipment_inventory_id TEXT;
ALTER TABLE company_departments ADD COLUMN maintenance_window TEXT;
ALTER TABLE company_departments ADD COLUMN safety_officer_name TEXT;
ALTER TABLE company_departments ADD COLUMN evacuation_assembly_point TEXT;
ALTER TABLE company_departments ADD COLUMN daily_standup_time TIME;
ALTER TABLE company_departments ADD COLUMN weekly_report_day TEXT;
ALTER TABLE company_departments ADD COLUMN meeting_room_capacity INTEGER;
ALTER TABLE company_departments ADD COLUMN is_shared_space BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours_spent NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN code_repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_ready BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN rollback_plan_attached BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN documentation_updated BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id TEXT;
ALTER TABLE project_tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN billable_status TEXT;
ALTER TABLE project_tasks ADD COLUMN invoice_reference_number TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;