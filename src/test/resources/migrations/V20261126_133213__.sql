DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_settings;
DROP USER IF EXISTS service_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER service_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_id INTEGER
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    bio TEXT,
    avatar_url TEXT,
    birth_date DATE,
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2)
);

CREATE TABLE department_assets (
    asset_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    asset_name TEXT NOT NULL,
    acquisition_date DATE,
    value_estimation NUMERIC(12, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    deadline DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    estimated_hours INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id),
    status TEXT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type TEXT,
    actor_user_id INTEGER REFERENCES users(user_id),
    target_table TEXT,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_settings (
    setting_key TEXT PRIMARY KEY,
    setting_value TEXT,
    is_encrypted BOOLEAN
);

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);

INSERT INTO users (username, email, access_level, department_id) VALUES ('admin_01', 'admin@corp.com', 10, 1);
INSERT INTO users (username, email, access_level, department_id) VALUES ('analyst_01', 'analyst@corp.com', 5, 2);

INSERT INTO projects (project_name, start_date, deadline, dept_id, priority_level) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 1, 1);
INSERT INTO projects (project_name, start_date, deadline, dept_id, priority_level) VALUES ('Rebranding', '2024-03-01', '2024-06-01', 2, 2);

INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_user_id, status) VALUES (1, 'Schema Design', 40, 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours, assigned_user_id, status) VALUES (2, 'Logo Design', 80, 2, 'Pending');

INSERT INTO audit_logs (action_type, actor_user_id, target_table) VALUES ('CREATE_PROJECT', 1, 'projects');
INSERT INTO audit_logs (action_type, actor_user_id, target_table) VALUES ('ASSIGN_TASK', 1, 'project_tasks');

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO service_manager;

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_room TEXT;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone TEXT;
ALTER TABLE system_settings ADD COLUMN last_updated_by TEXT;
ALTER TABLE department_assets ADD COLUMN maintenance_cycle_days INTEGER;
ALTER TABLE audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE audit_logs ADD COLUMN event_details TEXT;
ALTER TABLE user_profiles ADD COLUMN certifications TEXT;
ALTER TABLE system_settings ADD COLUMN category TEXT;
ALTER TABLE department_assets ADD COLUMN status_code TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE users ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE departments ADD COLUMN regional_office_code TEXT;
ALTER TABLE projects ADD COLUMN budget_approved BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN;
ALTER TABLE audit_logs ADD COLUMN transaction_id TEXT;
ALTER TABLE user_profiles ADD COLUMN social_handle TEXT;
ALTER TABLE system_settings ADD COLUMN access_roles TEXT;
ALTER TABLE department_assets ADD COLUMN vendor_name TEXT;
ALTER TABLE users ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE system_settings ADD COLUMN environment_type TEXT;
ALTER TABLE department_assets ADD COLUMN warranty_expiry DATE;
ALTER TABLE users ADD COLUMN education_level TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_email TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN risk_level TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE system_settings ADD COLUMN version_number TEXT;
ALTER TABLE department_assets ADD COLUMN depreciation_rate NUMERIC(5,2);
ALTER TABLE users ADD COLUMN slack_username TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_user_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_method TEXT;
ALTER TABLE user_profiles ADD COLUMN office_desk_number TEXT;
ALTER TABLE system_settings ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE department_assets ADD COLUMN purchase_price NUMERIC(12,2);
ALTER TABLE users ADD COLUMN employment_type TEXT;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN hours_spent INTEGER;
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN linkedin_url TEXT;
ALTER TABLE system_settings ADD COLUMN refresh_rate_seconds INTEGER;
ALTER TABLE department_assets ADD COLUMN asset_type TEXT;