DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users(id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_name TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title TEXT NOT NULL,
    status TEXT DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO users (username, email, department_id) VALUES ('jdoe', 'jdoe@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('asmith', 'asmith@company.com', 1);
INSERT INTO profiles (user_id, first_name, last_name) VALUES (1, 'John', 'Doe');
INSERT INTO profiles (user_id, first_name, last_name) VALUES (2, 'Alice', 'Smith');
INSERT INTO projects (title, description, start_date) VALUES ('Alpha', 'Core System Upgrade', '2024-01-01');
INSERT INTO tasks (project_id, assigned_to, title) VALUES (1, 1, 'Database Refactor');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Looks good');

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;
ALTER TABLE departments ADD COLUMN contact_email TEXT;
ALTER TABLE team_members ADD COLUMN reports_to INTEGER;
ALTER TABLE users ADD COLUMN job_title TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours REAL;
ALTER TABLE profiles ADD COLUMN linkedin_profile TEXT;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE users ADD COLUMN office_room TEXT;
ALTER TABLE team_members ADD COLUMN skills_list TEXT[];
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE tasks ADD COLUMN severity_level TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE profiles ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN timezone TEXT;
ALTER TABLE team_members ADD COLUMN project_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE users ADD COLUMN password_hash TEXT;
ALTER TABLE profiles ADD COLUMN personal_website TEXT;
ALTER TABLE projects ADD COLUMN is_open_source BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE team_members ADD COLUMN contract_type TEXT;
ALTER TABLE projects ADD COLUMN lifecycle_stage TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE profiles ADD COLUMN social_handle TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE departments ADD COLUMN primary_software TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE team_members ADD COLUMN assigned_role_id INTEGER;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_scope TEXT;
ALTER TABLE users ADD COLUMN language_preference TEXT;
ALTER TABLE profiles ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN tech_stack TEXT[];
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE users ADD COLUMN certification_level TEXT;
ALTER TABLE team_members ADD COLUMN full_time_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN access_level_code INTEGER;
ALTER TABLE profiles ADD COLUMN theme_preference TEXT;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE profiles ADD COLUMN bio_short TEXT;
ALTER TABLE projects ADD COLUMN internal_code_name TEXT;
ALTER TABLE tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE departments ADD COLUMN tax_id TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE team_members ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE tasks ADD COLUMN work_type_category TEXT;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT[];
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN display_name TEXT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN definition_of_done TEXT;
ALTER TABLE departments ADD COLUMN organizational_unit TEXT;
ALTER TABLE users ADD COLUMN shadow_user_id INTEGER;
ALTER TABLE team_members ADD COLUMN resource_allocation_pct INTEGER;
ALTER TABLE projects ADD COLUMN security_audit_date DATE;
ALTER TABLE tasks ADD COLUMN risk_factor_score INTEGER;
ALTER TABLE task_comments ADD COLUMN sentiment_score REAL;
ALTER TABLE users ADD COLUMN last_active_ip TEXT;
ALTER TABLE profiles ADD COLUMN availability_status TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE team_members ADD COLUMN team_capacity_impact INTEGER;
ALTER TABLE projects ADD COLUMN feature_set_list TEXT[];
ALTER TABLE tasks ADD COLUMN verification_step_count INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE users ADD COLUMN preferred_notification_method TEXT;
ALTER TABLE profiles ADD COLUMN nickname TEXT;
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE tasks ADD COLUMN custom_json_data_payload TEXT;
ALTER TABLE departments ADD COLUMN internal_routing_number TEXT;
ALTER TABLE users ADD COLUMN audit_log_id TEXT;
ALTER TABLE team_members ADD COLUMN offboarding_date DATE;
ALTER TABLE projects ADD COLUMN project_type_identifier TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_units TEXT;
ALTER TABLE task_comments ADD COLUMN encryption_key_id TEXT;
ALTER TABLE users ADD COLUMN legacy_system_id TEXT;
ALTER TABLE profiles ADD COLUMN profile_visibility_scope TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE tasks ADD COLUMN validation_status_code INTEGER;
ALTER TABLE departments ADD COLUMN manager_contact_info TEXT;
ALTER TABLE users ADD COLUMN user_group_id INTEGER;
ALTER TABLE team_members ADD COLUMN team_hierarchy_level INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN blocking_dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN user_agent_info TEXT;
ALTER TABLE users ADD COLUMN account_expiry_date DATE;
ALTER TABLE profiles ADD COLUMN preferences_json_blob TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT