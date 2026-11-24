DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    industry_sector TEXT,
    established_date DATE,
    employee_count INTEGER,
    tax_identifier TEXT UNIQUE,
    headquarters_city TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    annual_revenue NUMERIC(15, 2),
    region_code TEXT
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name TEXT NOT NULL,
    floor_number INTEGER,
    manager_name TEXT,
    budget_allocation NUMERIC(12, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    contact_email TEXT,
    office_wing CHAR(1),
    max_capacity INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    project_title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    budget_estimate NUMERIC(14, 2),
    project_status TEXT,
    client_name TEXT,
    lead_developer TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    full_name TEXT NOT NULL,
    role_title TEXT,
    join_date DATE,
    hourly_rate NUMERIC(8, 2),
    is_full_time BOOLEAN,
    specialization TEXT,
    emergency_contact TEXT,
    clearance_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    is_completed BOOLEAN,
    complexity_score INTEGER,
    assigned_to_member_id INTEGER REFERENCES project_members(member_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    sprint_number INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT ON companies TO data_analyst_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
ALTER TABLE companies ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE companies ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE company_departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE companies ALTER COLUMN company_name SET DATA TYPE VARCHAR(255);
ALTER TABLE company_departments ALTER COLUMN department_name SET DATA TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN project_title SET DATA TYPE VARCHAR(255);
ALTER TABLE project_members ALTER COLUMN full_name SET DATA TYPE VARCHAR(255);
ALTER TABLE project_tasks ALTER COLUMN task_description SET DATA TYPE TEXT;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN next_milestone_date DATE;
ALTER TABLE projects ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE companies ADD COLUMN website_url TEXT;
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE companies ADD COLUMN vat_number TEXT;
ALTER TABLE companies ADD COLUMN contact_person TEXT;
ALTER TABLE companies ADD COLUMN phone_number TEXT;
ALTER TABLE companies ADD COLUMN street_address TEXT;
ALTER TABLE companies ADD COLUMN postal_code TEXT;
ALTER TABLE companies ADD COLUMN country_code CHAR(2);
ALTER TABLE companies ADD COLUMN incorporation_year INTEGER;
ALTER TABLE company_departments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE company_departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE company_departments ADD COLUMN physical_location_id INTEGER;
ALTER TABLE company_departments ADD COLUMN alternative_contact_name TEXT;
ALTER TABLE company_departments ADD COLUMN project_capacity_limit INTEGER;
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN department_head_phone TEXT;
ALTER TABLE company_departments ADD COLUMN meeting_room_count INTEGER;
ALTER TABLE company_departments ADD COLUMN internal_slack_channel TEXT;
ALTER TABLE project_members ADD COLUMN employee_id TEXT;
ALTER TABLE project_members ADD COLUMN skype_id TEXT;
ALTER TABLE project_members ADD COLUMN linkedin_url TEXT;
ALTER TABLE project_members ADD COLUMN date_of_birth DATE;
ALTER TABLE project_members ADD COLUMN marital_status TEXT;
ALTER TABLE project_members ADD COLUMN blood_type TEXT;
ALTER TABLE project_members ADD COLUMN primary_skillset TEXT;
ALTER TABLE project_members ADD COLUMN certification_status TEXT;
ALTER TABLE project_members ADD COLUMN preferred_language TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN time_spent_manual_log NUMERIC(6,2);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_log_path TEXT;
ALTER TABLE project_tasks ADD COLUMN git_commit_hash TEXT