DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS application_svc;
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    recovery_email VARCHAR(255),
    failed_attempts INTEGER DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    timezone VARCHAR(50),
    language_code VARCHAR(10),
    avatar_url VARCHAR(500),
    phone_number VARCHAR(30)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES app_users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'System', 'Admin' FROM app_users WHERE username = 'admin_user';
INSERT INTO projects (owner_id, title, budget) SELECT user_id, 'Alpha Infrastructure', 50000.00 FROM app_users WHERE username = 'admin_user';
INSERT INTO project_tasks (project_id, task_name, task_details) SELECT project_id, 'Initialize Database', 'Run migration scripts' FROM projects WHERE title = 'Alpha Infrastructure';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS secondary_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS public_profile BOOLEAN DEFAULT TRUE;
INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Dev', 'Account' FROM app_users WHERE username = 'dev_user';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'Contributor' FROM projects p, app_users u WHERE p.title = 'Alpha Infrastructure' AND u.username = 'dev_user';
INSERT INTO project_tasks (project_id, task_name, task_details) SELECT project_id, 'Refactor Models', 'Clean up legacy schema' FROM projects WHERE title = 'Alpha Infrastructure';
INSERT INTO app_users (username, email) VALUES ('guest_user', 'guest@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Guest', 'Visitor' FROM app_users WHERE username = 'guest_user';
UPDATE app_users SET account_level = 2 WHERE username = 'dev_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE title = 'Alpha Infrastructure';
UPDATE project_tasks SET complexity_score = 5 WHERE task_name = 'Initialize Database';
UPDATE project_tasks SET complexity_score = 8 WHERE task_name = 'Refactor Models';
INSERT INTO app_users (username, email) VALUES ('tester_user', 'tester@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Quality', 'Assurance' FROM app_users WHERE username = 'tester_user';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'Reviewer' FROM projects p, app_users u WHERE p.title = 'Alpha Infrastructure' AND u.username = 'tester_user';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS category_tag VARCHAR(50);
UPDATE projects SET internal_code = 'AI-001' WHERE title = 'Alpha Infrastructure';
UPDATE project_tasks SET category_tag = 'Backend' WHERE task_name = 'Initialize Database';
UPDATE project_tasks SET category_tag = 'Architecture' WHERE task_name = 'Refactor Models';
INSERT INTO app_users (username, email) VALUES ('audit_user', 'audit@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Internal', 'Auditor' FROM app_users WHERE username = 'audit_user';
UPDATE app_users SET is_active = FALSE WHERE username = 'guest_user';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS job_title VARCHAR(100);
UPDATE user_profiles SET job_title = 'System Administrator' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'admin_user');
UPDATE user_profiles SET job_title = 'Software Engineer' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'dev_user');
UPDATE user_profiles SET job_title = 'QA Engineer' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'tester_user');
UPDATE user_profiles SET job_title = 'Auditor' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'audit_user');
INSERT INTO project_tasks (project_id, task_name, task_details, complexity_score) SELECT project_id, 'Security Review', 'Validate encryption', 10 FROM projects WHERE title = 'Alpha Infrastructure';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'Auditor' FROM projects p, app_users u WHERE p.title = 'Alpha Infrastructure' AND u.username = 'audit_user';
UPDATE project_tasks SET category_tag = 'Compliance' WHERE task_name = 'Security Review';
UPDATE app_users SET account_level = 5 WHERE username = 'admin_user';
UPDATE app_users SET account_level = 3 WHERE username = 'audit_user';
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE user_profiles ALTER COLUMN public_profile SET DEFAULT TRUE;
ALTER TABLE app_users ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_members ALTER COLUMN can_edit SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN can_delete SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'OPEN';
ALTER TABLE project_tasks ALTER COLUMN complexity_score SET DEFAULT 1;
ALTER TABLE app_users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
UPDATE projects SET status = 'OPEN' WHERE status IS NULL;
UPDATE project_tasks SET complexity_score = 1 WHERE complexity_score IS NULL;
UPDATE app_users SET is_active = TRUE WHERE is_active IS NULL;
UPDATE app_users SET account_level = 1 WHERE account_level IS NULL;
UPDATE projects SET is_archived = FALSE WHERE is_archived IS NULL;
UPDATE user_profiles SET public_profile = TRUE WHERE public_profile IS NULL;
UPDATE project_members SET can_edit = FALSE WHERE can_edit IS NULL;
UPDATE project_members SET can_delete = FALSE WHERE can_delete IS NULL;
UPDATE project_tasks SET is_completed = FALSE WHERE is_completed IS NULL;
INSERT INTO app_users (username, email) VALUES ('bot_user', 'bot@system.local');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Automation', 'Bot' FROM app_users WHERE username = 'bot_user';
UPDATE app_users SET is_active = FALSE WHERE username = 'bot_user';
ALTER TABLE app_users ALTER COLUMN recovery_email SET DEFAULT 'none@none.com';
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE app_users ALTER COLUMN username SET NOT NULL;
ALTER TABLE app_users ALTER COLUMN email SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
INSERT INTO app_users (username, email) VALUES ('temp_user', 'temp@system.local');
DELETE FROM app_users WHERE username = 'temp_user';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS visibility_mode VARCHAR(20) DEFAULT 'private';
UPDATE projects SET visibility_mode = 'private' WHERE visibility_mode IS NULL;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS mfa_enabled BOOLEAN DEFAULT FALSE;
UPDATE app_users SET mfa_enabled = TRUE WHERE username = 'admin_user';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_color VARCHAR(7) DEFAULT '#FFFFFF';
UPDATE user_profiles SET profile_color = '#000000' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'admin_user');
UPDATE user_profiles SET profile_color = '#FF0000' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'dev_user');
UPDATE user_profiles SET profile_color = '#00FF00' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'tester_user');
UPDATE user_profiles SET profile_color = '#0000FF' WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'audit_user');
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_rank INTEGER DEFAULT 1;
UPDATE project_tasks SET priority_rank = 1 WHERE priority_rank IS NULL;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_percentage INTEGER DEFAULT 0;
UPDATE projects SET progress_percentage = 10 WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS permissions_inherited BOOLEAN DEFAULT TRUE;
UPDATE project_members SET permissions_inherited = TRUE WHERE permissions_inherited IS NULL;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
UPDATE user_profiles SET last_modified = CURRENT_TIMESTAMP;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS preferred_theme VARCHAR(20) DEFAULT 'light';
UPDATE app_users SET preferred_theme = 'dark' WHERE username = 'admin_user';
UPDATE app_users SET preferred_theme = 'dark' WHERE username = 'dev_user';
UPDATE app_users SET preferred_theme = 'light' WHERE username = 'tester_user';
UPDATE app_users SET preferred_theme = 'light' WHERE username = 'audit_user';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_audience VARCHAR(100);
UPDATE projects SET target_audience = 'Internal' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_task_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS is_verified BOOLEAN DEFAULT FALSE;
UPDATE app_users SET is_verified = TRUE WHERE username IN ('admin_user', 'dev_user', 'tester_user', 'audit_user');
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS education_history TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(200);
UPDATE projects SET client_name = 'Corporate Internal' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS recurrence_rule VARCHAR(100);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS subscription_type VARCHAR(50) DEFAULT 'free';
UPDATE app_users SET subscription_type = 'premium' WHERE username = 'admin_user';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS display_name VARCHAR(200);
UPDATE user_profiles SET display_name = first_name || ' ' || last_name;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_type VARCHAR(50);
UPDATE projects SET project_type = 'Software Development' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS task_type VARCHAR(50);
UPDATE project_tasks SET task_type = 'Bug' WHERE task_name = 'Initialize Database';
UPDATE project_tasks SET task_type = 'Feature' WHERE task_name = 'Refactor Models';
UPDATE project_tasks SET task_type = 'Documentation' WHERE task_name = 'Security Review';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS profile_image_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS owner_department_id INTEGER;
UPDATE projects SET owner_department_id = 101 WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_gate_status VARCHAR(20) DEFAULT 'pending';
UPDATE project_tasks SET quality_gate_status = 'passed' WHERE task_name = 'Initialize Database';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_login_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS social_links TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS billing_cycle VARCHAR(20) DEFAULT 'monthly';
UPDATE projects SET billing_cycle = 'yearly' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS automation_script_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS hobbies TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_template BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_template = FALSE WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS impact_level VARCHAR(20) DEFAULT 'low';
UPDATE project_tasks SET impact_level = 'high' WHERE task_name = 'Security Review';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
UPDATE app_users SET last_password_change = CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS signature_text TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_question_index INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_phone VARCHAR(30);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS stakeholder_count INTEGER DEFAULT 0;
UPDATE projects SET stakeholder_count = 5 WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_item_status VARCHAR(20) DEFAULT 'active';
UPDATE project_tasks SET work_item_status = 'active' WHERE task_name = 'Security Review';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS data_sharing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS meeting_frequency VARCHAR(50);
UPDATE projects SET meeting_frequency = 'weekly' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_count INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS personal_website VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS delivery_phase VARCHAR(20);
UPDATE projects SET delivery_phase = 'design' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS validation_log TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS authentication_token VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS awards_list TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS total_milestones INTEGER DEFAULT 0;
UPDATE projects SET total_milestones = 3 WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_required BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET review_required = FALSE WHERE task_name = 'Initialize Database';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS access_log_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS volunteer_hours INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS feedback_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS effort_estimate_days INTEGER DEFAULT 1;
UPDATE project_tasks SET effort_estimate_days = 2 WHERE task_name = 'Refactor Models';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS session_timeout_minutes INTEGER DEFAULT 30;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS skill_set TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS launch_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS is_external_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notification_settings TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS bio_updated_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS regulatory_standard VARCHAR(50);
UPDATE projects SET regulatory_standard = 'ISO27001' WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_path VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS verification_code VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS certification_list TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS project_risk_score INTEGER DEFAULT 0;
UPDATE projects SET project_risk_score = 2 WHERE title = 'Alpha Infrastructure';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS owner_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS registration_source VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_visibility_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS closure_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_summary TEXT;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS version_number VARCHAR(10) DEFAULT '1.0';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS last_updated_by INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS account_tier_limit INTEGER DEFAULT 100;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS avatar_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS creation_method VARCHAR(50) DEFAULT 'manual';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS referral_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS primary_language VARCHAR(50) DEFAULT 'English';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS test_coverage_percentage INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS login_attempt_limit INTEGER DEFAULT 5;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS secondary_email_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS resource_allocation_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS ticket_priority_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS encryption_key_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS team_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS password_hash_type VARCHAR(20) DEFAULT 'bcrypt';
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS display_format VARCHAR(50) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN IF NOT EXISTS external_ref_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_type_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS audit_trail_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS profile_tagline VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS archived_by_user_id INTEGER;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS mfa_secret_key VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS last_seen_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS environment_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS estimated_cost NUMERIC(15, 2);
UPDATE project_tasks SET estimated_cost = 100.00 WHERE task_name = 'Initialize Database';