DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_member;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_member WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status TEXT DEFAULT 'pending'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    date_of_birth DATE,
    preferences_data TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT DEFAULT 'draft',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'open'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@example.com', 'active');
INSERT INTO users (username, email, account_status) VALUES ('worker_user', 'worker@example.com', 'active');
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Alpha Project', CURRENT_DATE, 50000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Initial Setup', 1, 2);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users TO team_member;
GRANT SELECT ON projects TO team_member;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO team_member;
GRANT SELECT, INSERT ON task_comments TO team_member;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permission_level TEXT DEFAULT 'read';
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER;
ALTER TABLE projects ADD COLUMN contact_person TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE users ADD COLUMN timezone TEXT DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_assignments ADD COLUMN status_update_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_key TEXT;
ALTER TABLE users ADD COLUMN security_clearance TEXT;
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN milestone_name TEXT;
ALTER TABLE project_assignments ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN contract_type TEXT;
ALTER TABLE projects ADD COLUMN governance_policy TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_gate BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN start_date_effective DATE;
ALTER TABLE users ADD COLUMN language_pref TEXT DEFAULT 'en';
ALTER TABLE projects ADD COLUMN legacy_system_id TEXT;
ALTER TABLE project_tasks ADD COLUMN ticket_number TEXT;
ALTER TABLE project_assignments ADD COLUMN reassign_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN geo_region TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code TEXT;
ALTER TABLE task_comments ADD COLUMN visibility_mode TEXT DEFAULT 'public';
ALTER TABLE project_members ADD COLUMN remote_access BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN payroll_id TEXT;
ALTER TABLE projects ADD COLUMN archival_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN documentation_url TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE users ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_token TEXT;
ALTER TABLE users ADD COLUMN access_card_id TEXT;
ALTER TABLE projects ADD COLUMN client_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN resource_allocation_id TEXT;
ALTER TABLE users ADD COLUMN desk_number TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact TEXT;
ALTER TABLE project_tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN portal_login_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN team_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE users ADD COLUMN profile_status TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window TEXT;
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_members ADD COLUMN last_access_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN custom_theme TEXT;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN priority_weight NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN regulatory_body TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN author_ip_address TEXT;
ALTER TABLE project_members ADD COLUMN invite_token TEXT;
ALTER TABLE users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cost_center_id TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env TEXT;
ALTER TABLE project_assignments ADD COLUMN fulfillment_status TEXT;
ALTER TABLE users ADD COLUMN onboarding_date DATE;
ALTER TABLE projects ADD COLUMN legal_doc_reference TEXT;
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE task_comments ADD COLUMN spam_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN termination_date DATE;
ALTER TABLE users ADD COLUMN alternate_phone TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN sign_off_by INTEGER;
ALTER TABLE users ADD COLUMN portal_theme TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE project_members ADD COLUMN training_status TEXT;
ALTER TABLE users ADD COLUMN emergency_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_mitigation_plan TEXT;
ALTER TABLE project_tasks ADD COLUMN impact_level TEXT;
ALTER TABLE project_assignments ADD COLUMN delivery_phase TEXT;
ALTER TABLE users ADD COLUMN login_provider TEXT;
ALTER TABLE projects ADD COLUMN environmental_impact TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_group TEXT;
ALTER TABLE task_comments ADD COLUMN delete_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN contract_ref TEXT;
ALTER TABLE users ADD COLUMN badge_number TEXT;
ALTER TABLE projects ADD COLUMN external_id TEXT;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;