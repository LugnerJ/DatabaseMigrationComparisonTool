DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS migration_svc_user;
DROP USER IF EXISTS reporting_read_user;
CREATE USER migration_svc_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    joined_date DATE DEFAULT CURRENT_DATE,
    account_status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP WITH TIME ZONE,
    preferences TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    owner_id INTEGER REFERENCES users_profiles(id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority INTEGER,
    tags TEXT[],
    meta_data TEXT,
    created_by INTEGER REFERENCES users_profiles(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    severity VARCHAR(20),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    version_number INTEGER DEFAULT 1
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users_profiles(id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role_assigned VARCHAR(50),
    access_level VARCHAR(20),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_svc_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_read_user;
INSERT INTO departments (name, code, description) VALUES ('Engineering', 'ENG', 'Core software development department');
INSERT INTO departments (name, code, description) VALUES ('Product', 'PRD', 'Product management and planning');
INSERT INTO users_profiles (username, email, first_name, last_name) VALUES ('admin_user', 'admin@org.com', 'System', 'Admin');
INSERT INTO projects (project_name, project_code, owner_id, budget, status) VALUES ('Migration Alpha', 'MIG-001', 1, 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Initial Database Schema Setup', 'completed');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'User Migration Scripting', 'pending');
INSERT INTO project_tasks (project_id, task_title, status) VALUES (1, 'Performance Tuning', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial setup complete');
INSERT INTO project_assignments (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Developer');
ALTER TABLE projects ADD COLUMN version_hash VARCHAR(64);
ALTER TABLE users_profiles ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'draft';
ALTER TABLE users_profiles ALTER COLUMN account_status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN version_number SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT true;
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN biography TEXT;
ALTER TABLE projects ADD COLUMN configuration_json TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids INTEGER[];
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT false;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE departments ADD COLUMN regional_office VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT false;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT false;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN last_review_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_profiles ADD COLUMN password_hash TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3,2);
ALTER TABLE users_profiles ADD COLUMN subscription_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived BOOLEAN DEFAULT false;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN expires_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);
ALTER TABLE users_profiles ADD COLUMN contact_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN work_ratio NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN clearance_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN flag_status BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN DEFAULT true;
ALTER TABLE projects ADD COLUMN analytics_enabled BOOLEAN DEFAULT true;
ALTER TABLE users_profiles ADD COLUMN nickname VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_run BOOLEAN DEFAULT false;
ALTER TABLE task_comments ADD COLUMN author_ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN access_start_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT false;
ALTER TABLE users_profiles ADD COLUMN two_factor_backup_code TEXT;
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN custom_json_data TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE departments ADD COLUMN access_control_group_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN workflow_stage_id INTEGER;
ALTER TABLE task_comments ADD COLUMN pinned_status BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN primary_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE users_profiles ADD COLUMN social_links_json TEXT;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN hidden_status BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN resource_group_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN security_question_answer TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN delegated_to_id INTEGER;
ALTER TABLE projects ADD COLUMN active_sprint_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN last_password_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN operational_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE task_comments ADD COLUMN emoji_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN override_rules_json TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list_json TEXT;
ALTER TABLE users_profiles ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN virtual_meeting_url TEXT;
ALTER TABLE project_tasks ADD COLUMN regression_suite_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN availability_percent NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN financial_model_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN temporary_password_flag BOOLEAN DEFAULT false;
ALTER TABLE departments ADD COLUMN timezone_offset INTEGER;
ALTER TABLE project_tasks ADD COLUMN bug_severity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_list_json TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_set_mask INTEGER;
ALTER TABLE projects ADD COLUMN data_retention_policy_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN lockout_until TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT true;
ALTER TABLE project_tasks ADD COLUMN feature_flag_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT false;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20)