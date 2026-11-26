DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    tax_id TEXT UNIQUE NOT NULL,
    founded_date DATE,
    contact_email TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    status TEXT,
    deadline DATE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON companies TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON companies TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN office_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN job_title TEXT;
ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile TEXT;
ALTER TABLE employees ADD COLUMN github_profile TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN shift_start TIME;
ALTER TABLE employees ADD COLUMN shift_end TIME;
ALTER TABLE employees ADD COLUMN vacation_days_left INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN region TEXT;
ALTER TABLE employees ADD COLUMN time_zone TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN contract_type TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN allergies TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE employees ADD COLUMN skype_id TEXT;
ALTER TABLE employees ADD COLUMN slack_username TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_relationship TEXT;
ALTER TABLE employees ADD COLUMN marital_status TEXT;
ALTER TABLE employees ADD COLUMN education_level TEXT;
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE employees ADD COLUMN internal_rank TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_allocated INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN repo_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE projects ADD COLUMN jira_link TEXT;
ALTER TABLE projects ADD COLUMN confluence_link TEXT;
ALTER TABLE projects ADD COLUMN primary_language TEXT;
ALTER TABLE projects ADD COLUMN hosting_provider TEXT;
ALTER TABLE projects ADD COLUMN domain_name TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN security_standard TEXT;
ALTER TABLE projects ADD COLUMN compliance_needs TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN maintenance_status TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_id TEXT;
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN support_channel TEXT;
ALTER TABLE projects ADD COLUMN incident_contact TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE projects ADD COLUMN server_region TEXT;
ALTER TABLE projects ADD COLUMN architectural_style TEXT;
ALTER TABLE projects ADD COLUMN ci_cd_tool TEXT;
ALTER TABLE projects ADD COLUMN testing_framework TEXT;
ALTER TABLE projects ADD COLUMN logger_config TEXT;
ALTER TABLE projects ADD COLUMN cache_type TEXT;
ALTER TABLE projects ADD COLUMN database_engine TEXT;
ALTER TABLE projects ADD COLUMN storage_limit_gb INTEGER;
ALTER TABLE projects ADD COLUMN backup_frequency TEXT;
ALTER TABLE projects ADD COLUMN ssl_provider TEXT;
ALTER TABLE projects ADD COLUMN load_balancer_type TEXT;
ALTER TABLE projects ADD COLUMN auto_scaling_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN monitor_system TEXT;
ALTER TABLE projects ADD COLUMN alert_recipient TEXT;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN encryption_algorithm TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window TEXT;
ALTER TABLE projects ADD COLUMN vpn_required BOOLEAN;
ALTER TABLE projects ADD COLUMN project_code_name TEXT;
ALTER TABLE projects ADD COLUMN owner_department TEXT;
ALTER TABLE projects ADD COLUMN business_unit TEXT;
ALTER TABLE projects ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN quarter_target TEXT;
ALTER TABLE projects ADD COLUMN marketing_lead TEXT;
ALTER TABLE projects ADD COLUMN sales_representative TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status TEXT;
ALTER TABLE projects ADD COLUMN patent_pending BOOLEAN;
ALTER TABLE projects ADD COLUMN trade_secret_status TEXT;
ALTER TABLE projects ADD COLUMN contract_number TEXT;
ALTER TABLE projects ADD COLUMN service_level_agreement TEXT;
ALTER TABLE projects ADD COLUMN cancellation_policy TEXT;
ALTER TABLE projects ADD COLUMN renewal_date DATE;
ALTER TABLE projects ADD COLUMN license_key TEXT;
ALTER TABLE projects ADD COLUMN software_version TEXT;
ALTER TABLE projects ADD COLUMN dependency_list TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE projects ADD COLUMN procurement_id TEXT;