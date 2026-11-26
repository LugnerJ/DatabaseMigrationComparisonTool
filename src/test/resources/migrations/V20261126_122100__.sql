DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_phases;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    organization_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    domain TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE organization_departments (
    department_id SERIAL PRIMARY KEY,
    organization_id INTEGER REFERENCES organizations(organization_id),
    department_name TEXT NOT NULL,
    budget_limit NUMERIC(15, 2),
    head_of_department TEXT
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES organization_departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    biography TEXT,
    date_of_birth DATE,
    preferences_theme TEXT DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    organization_id INTEGER REFERENCES organizations(organization_id),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_phases (
    phase_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    phase_name TEXT NOT NULL,
    sequence_order INTEGER NOT NULL,
    planned_completion_date DATE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assignment TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    phase_id INTEGER REFERENCES project_phases(phase_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    status TEXT DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    actor_id INTEGER REFERENCES users(user_id),
    action_type TEXT NOT NULL,
    target_table TEXT,
    target_id INTEGER,
    occured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    raw_details TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO organizations (name, domain) VALUES ('Global Tech', 'globaltech.example.com');
INSERT INTO organization_departments (organization_id, department_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@globaltech.com', 1);
INSERT INTO projects (name, description, organization_id) VALUES ('Cloud Migration', 'Migrating legacy services', 1);
INSERT INTO project_phases (project_id, phase_name, sequence_order) VALUES (1, 'Analysis', 1);
INSERT INTO system_audit_logs (actor_id, action_type, target_table) VALUES (1, 'INITIALIZE', 'organizations');
INSERT INTO user_profiles (user_id, biography) VALUES (1, 'System administrator profile.');
INSERT INTO project_tasks (phase_id, assigned_user_id, title) VALUES (1, 1, 'Analyze dependencies');
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN status TEXT DEFAULT 'draft';
ALTER TABLE organization_departments ADD COLUMN location_code TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE system_audit_logs ADD COLUMN severity_level TEXT;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE organizations ADD COLUMN registration_number TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE organization_departments ADD COLUMN office_building TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE system_audit_logs ADD COLUMN ip_address TEXT;
ALTER TABLE user_profiles ADD COLUMN social_links TEXT;
ALTER TABLE project_phases ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE organizations ADD COLUMN contact_email TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE organization_departments ADD COLUMN contact_phone TEXT;
ALTER TABLE system_audit_logs ADD COLUMN session_id TEXT;
ALTER TABLE user_profiles ADD COLUMN bio_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN is_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN country TEXT;
ALTER TABLE users ADD COLUMN account_status TEXT;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE organization_departments ADD COLUMN internal_code TEXT;
ALTER TABLE system_audit_logs ADD COLUMN machine_name TEXT;
ALTER TABLE user_profiles ADD COLUMN public_profile BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_phases ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE organization_departments ADD COLUMN floor_number INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN request_id TEXT;
ALTER TABLE user_profiles ADD COLUMN custom_signature TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_level TEXT;
ALTER TABLE project_phases ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE organizations ADD COLUMN sector TEXT;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN visibility_mode TEXT;
ALTER TABLE project_members ADD COLUMN expertise_level TEXT;
ALTER TABLE organization_departments ADD COLUMN department_head_email TEXT;
ALTER TABLE system_audit_logs ADD COLUMN client_browser TEXT;
ALTER TABLE user_profiles ADD COLUMN timezone TEXT;
ALTER TABLE project_tasks ADD COLUMN task_type TEXT;
ALTER TABLE project_phases ADD COLUMN completion_percentage INTEGER;
ALTER TABLE organizations ADD COLUMN tax_id TEXT;
ALTER TABLE users ADD COLUMN bio_short TEXT;
ALTER TABLE projects ADD COLUMN archieved_at TIMESTAMP;
ALTER TABLE project_members ADD COLUMN last_check_in TIMESTAMP;
ALTER TABLE organization_departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE system_audit_logs ADD COLUMN error_code TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_file_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN blockers TEXT;
ALTER TABLE project_phases ADD COLUMN phase_goal TEXT;
ALTER TABLE organizations ADD COLUMN currency_code TEXT;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE project_members ADD COLUMN department_id INTEGER;
ALTER TABLE organization_departments ADD COLUMN secondary_location TEXT;
ALTER TABLE system_audit_logs ADD COLUMN log_category TEXT;
ALTER TABLE user_profiles ADD COLUMN linkedin_handle TEXT;
ALTER TABLE project_tasks ADD COLUMN assignee_notes TEXT;
ALTER TABLE project_phases ADD COLUMN phase_owner_id INTEGER;
ALTER TABLE organizations ADD COLUMN parent_organization_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_path TEXT;
ALTER TABLE projects ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_members ADD COLUMN role_description TEXT;
ALTER TABLE organization_departments ADD COLUMN min_employees INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN event_source TEXT;
ALTER TABLE user_profiles ADD COLUMN twitter_handle TEXT;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_phases ADD COLUMN estimated_cost NUMERIC(15, 2);
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN join_source TEXT;
ALTER TABLE organization_departments ADD COLUMN max_employees INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN processing_time_ms INTEGER;
ALTER TABLE user_profiles ADD COLUMN github_handle TEXT;
ALTER TABLE project_tasks ADD COLUMN external_link TEXT;
ALTER TABLE project_phases ADD COLUMN dependencies TEXT;
ALTER TABLE organizations ADD COLUMN established_date DATE;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE projects ADD COLUMN is_private BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN assignment_end_date DATE;
ALTER TABLE organization_departments ADD COLUMN room_number TEXT;
ALTER TABLE system_audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE user_profiles ADD COLUMN personal_website TEXT;
ALTER TABLE project_tasks ADD COLUMN task_labels TEXT[];
ALTER TABLE project_phases ADD COLUMN deliverables TEXT[];
ALTER TABLE organizations ADD COLUMN primary_contact_person TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE project_members ADD COLUMN is_team_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE organization_departments ADD COLUMN division_name TEXT;
ALTER TABLE system_audit_logs ADD COLUMN stack_trace TEXT;
ALTER TABLE user_profiles ADD COLUMN skills TEXT[];
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_phases ADD COLUMN status_updates TEXT;