DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS auditor_user_01;
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name TEXT NOT NULL,
    tax_id TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    website_url TEXT,
    headquarters_address TEXT,
    contact_email TEXT,
    fax_number TEXT,
    registration_date DATE
);
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name TEXT NOT NULL,
    manager_name TEXT,
    budget_code TEXT,
    office_location TEXT,
    staff_count INTEGER,
    opening_date DATE,
    department_head_id INTEGER,
    internal_notes TEXT
);
CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    full_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    job_title TEXT,
    salary_tier INTEGER,
    access_level INTEGER,
    bio_text TEXT
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code TEXT UNIQUE NOT NULL,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    deadline_date DATE,
    budget_amount INTEGER,
    priority_level INTEGER,
    status_state TEXT,
    manager_user_id INTEGER REFERENCES profiles(user_id)
);
CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES profiles(user_id),
    role_assignment TEXT,
    date_joined DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours INTEGER,
    notes TEXT,
    internal_status TEXT,
    security_clearance INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES profiles(user_id),
    due_date DATE,
    estimated_duration_days INTEGER,
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    task_description TEXT,
    dependency_task_id INTEGER
);
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER auditor_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON profiles TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user_01;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user_01;
GRANT SELECT ON organizations TO auditor_user_01;
GRANT SELECT ON departments TO auditor_user_01;
GRANT SELECT ON profiles TO auditor_user_01;
GRANT SELECT ON projects TO auditor_user_01;
GRANT SELECT ON project_members TO auditor_user_01;
GRANT SELECT ON project_tasks TO auditor_user_01;
ALTER TABLE organizations ADD COLUMN legacy_system_id TEXT;
ALTER TABLE organizations ADD COLUMN audit_trail_log TEXT;
ALTER TABLE organizations ADD COLUMN record_version INTEGER;
ALTER TABLE organizations ADD COLUMN last_updated_by TEXT;
ALTER TABLE organizations ADD COLUMN encryption_key_ref TEXT;
ALTER TABLE organizations ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE organizations ADD COLUMN documentation_path TEXT;
ALTER TABLE organizations ADD COLUMN secondary_contact TEXT;
ALTER TABLE organizations ADD COLUMN region_code TEXT;
ALTER TABLE organizations ADD COLUMN primary_language TEXT;
ALTER TABLE departments ADD COLUMN operational_hours TEXT;
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;
ALTER TABLE departments ADD COLUMN server_cluster_id TEXT;
ALTER TABLE departments ADD COLUMN maintenance_window TEXT;
ALTER TABLE departments ADD COLUMN emergency_contact TEXT;
ALTER TABLE departments ADD COLUMN power_consumption_unit INTEGER;
ALTER TABLE departments ADD COLUMN hardware_count INTEGER;
ALTER TABLE departments ADD COLUMN software_license_count INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE departments ADD COLUMN security_zone TEXT;
ALTER TABLE profiles ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE profiles ADD COLUMN password_reset_token TEXT;
ALTER TABLE profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE profiles ADD COLUMN phone_number TEXT;
ALTER TABLE profiles ADD COLUMN user_timezone TEXT;
ALTER TABLE profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE profiles ADD COLUMN notification_preference TEXT;
ALTER TABLE profiles ADD COLUMN is_locked_out BOOLEAN;
ALTER TABLE profiles ADD COLUMN login_attempts INTEGER;
ALTER TABLE profiles ADD COLUMN verification_code TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_env TEXT;
ALTER TABLE projects ADD COLUMN slack_channel_id TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key TEXT;
ALTER TABLE projects ADD COLUMN client_reference_id TEXT;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN estimated_cost INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_cost INTEGER;
ALTER TABLE project_tasks ADD COLUMN archived_date DATE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER