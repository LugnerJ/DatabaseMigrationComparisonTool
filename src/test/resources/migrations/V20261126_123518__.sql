DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    avatar_url VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    hours_allocated NUMERIC(10, 2),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('viewer_user', 'viewer@example.com');

INSERT INTO projects (project_name, description, status) VALUES ('Alpha', 'Core System Migration', 'in-progress');
INSERT INTO projects (project_name, description, status) VALUES ('Beta', 'UI Refresh', 'planned');
INSERT INTO projects (project_name, description, status) VALUES ('Gamma', 'Data Warehouse', 'on-hold');

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Setup DB Schema', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Migrate User Data', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Design Wireframes', 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Schema validation successful');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for production access');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'System', 'Admin', 'Primary administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Guest', 'Reader', 'Read only access account');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Contributor');

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40.00);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 1, 20.00);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 2, 15.00);

UPDATE projects SET budget = 50000.00 WHERE project_name = 'Alpha';
UPDATE projects SET budget = 25000.00 WHERE project_name = 'Beta';
UPDATE projects SET budget = 100000.00 WHERE project_name = 'Gamma';

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE users SET is_active = FALSE WHERE username = 'viewer_user';

UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Setup DB Schema';
UPDATE project_tasks SET priority = 5 WHERE project_id = 2;

UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%waiting%';

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('manager_one', 'mgr1@example.com');
INSERT INTO users (username, email) VALUES ('contractor_a', 'conA@example.com');
INSERT INTO users (username, email) VALUES ('contractor_b', 'conB@example.com');

INSERT INTO projects (project_name, description, status) VALUES ('Delta', 'Internal Tools', 'planned');
INSERT INTO projects (project_name, description, status) VALUES ('Epsilon', 'Mobile App', 'in-progress');

INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Refactor API', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'iOS Build', 1);

UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 5;

ALTER TABLE users ADD COLUMN department VARCHAR(50);
ALTER TABLE users ALTER COLUMN department SET DEFAULT 'General';

UPDATE users SET department = 'Engineering' WHERE username LIKE 'dev%';
UPDATE users SET department = 'Management' WHERE username = 'manager_one';

INSERT INTO project_members (project_id, user_id, role) VALUES (4, 3, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 4, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (5, 5, 'Engineer');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Reviewing core architecture');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 4, 'Build pipeline failing');

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'P-001' WHERE project_name = 'Alpha';
UPDATE projects SET internal_code = 'P-002' WHERE project_name = 'Beta';
UPDATE projects SET internal_code = 'P-003' WHERE project_name = 'Gamma';
UPDATE projects SET internal_code = 'P-004' WHERE project_name = 'Delta';
UPDATE projects SET internal_code = 'P-005' WHERE project_name = 'Epsilon';

ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(50);
UPDATE user_profiles SET social_handle = '@admin' WHERE user_id = 1;

ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 1;
UPDATE task_comments SET reaction_count = 2 WHERE comment_id = 2;

ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
UPDATE project_assignments SET is_billable = FALSE WHERE assignment_id = 3;

ALTER TABLE projects ADD COLUMN category VARCHAR(30) DEFAULT 'Software';
UPDATE projects SET category = 'Infrastructure' WHERE project_name = 'Gamma';

ALTER TABLE users ADD COLUMN employee_id SERIAL;
ALTER TABLE users ALTER COLUMN phone_number SET DEFAULT 'N/A';

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'John', 'Doe');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Jane', 'Smith');

UPDATE project_tasks SET deadline = '2024-12-31' WHERE project_id = 1;
UPDATE project_tasks SET deadline = '2025-06-01' WHERE project_id = 5;

ALTER TABLE project_tasks ADD COLUMN description TEXT;
UPDATE project_tasks SET description = 'Perform thorough testing' WHERE task_id = 1;

ALTER TABLE users ADD COLUMN language_preference VARCHAR(10) DEFAULT 'EN';
UPDATE users SET language_preference = 'FR' WHERE username = 'contractor_b';

ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER DEFAULT 40;
UPDATE project_members SET hours_per_week = 20 WHERE role = 'Contributor';

ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
UPDATE projects SET client_name = 'ACME Corp' WHERE project_name = 'Alpha';

ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
UPDATE task_comments SET is_deleted = FALSE;

ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20) DEFAULT 'Pending';
UPDATE project_assignments SET completion_status = 'Done' WHERE assignment_id = 1;

ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'Private';
UPDATE projects SET visibility = 'Public' WHERE status = 'in-progress';

ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
UPDATE users SET security_level = 5 WHERE username = 'admin_user';

ALTER TABLE user_profiles ADD COLUMN address TEXT;
UPDATE user_profiles SET address = '123 Main St, New York' WHERE user_id = 1;

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 1;
UPDATE project_tasks SET complexity_score = 10 WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = 1 WHERE created_by IS NULL;

ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(10) DEFAULT 'Low';
UPDATE task_comments SET importance_level = 'High' WHERE reaction_count > 3;

ALTER TABLE users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
UPDATE users SET timezone = 'EST' WHERE username = 'dev_one';

ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
UPDATE project_members SET active_flag = FALSE WHERE joined_at < '2023-01-01';

ALTER TABLE project_tasks ADD COLUMN tag_list VARCHAR(255);
UPDATE project_tasks SET tag_list = 'backend,db' WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
UPDATE projects SET archive_flag = TRUE WHERE status = 'on-hold';

ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
UPDATE user_profiles SET emergency_contact = 'Jane Doe' WHERE user_id = 1;

ALTER TABLE projects ADD COLUMN template_id INTEGER DEFAULT 0;
UPDATE projects SET template_id = 101 WHERE project_name = 'Delta';

ALTER TABLE users ADD COLUMN preferred_color_theme VARCHAR(20) DEFAULT 'Light';
UPDATE users SET preferred_color_theme = 'Dark' WHERE username = 'dev_one';

ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
UPDATE project_tasks SET recurrence_rule = 'FREQ=WEEKLY' WHERE task_id = 5;

ALTER TABLE project_members ADD COLUMN comments TEXT;
UPDATE project_members SET comments = 'Key team member' WHERE role = 'Lead';

ALTER TABLE projects ADD COLUMN logo_blob_reference VARCHAR(200);
UPDATE projects SET logo_blob_reference = '/assets/logo_alpha.png' WHERE project_name = 'Alpha';

ALTER TABLE user_profiles ADD COLUMN LinkedIn_url VARCHAR(255);
UPDATE user_profiles SET LinkedIn_url = 'https://linkedin.com/in/test' WHERE user_id = 3;

ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN DEFAULT FALSE;
UPDATE task_comments SET attachment_flag = TRUE WHERE comment_id = 1;

ALTER TABLE projects ADD COLUMN sprint_length_days INTEGER DEFAULT 14;
UPDATE projects SET sprint_length_days = 21 WHERE status = 'in-progress';

ALTER TABLE users ADD COLUMN account_expiry DATE;
UPDATE users SET account_expiry = '2026-01-01' WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN automated_test_flag BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET automated_test_flag = TRUE WHERE task_id = 4;

ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER DEFAULT 0;
UPDATE projects SET risk_assessment_score = 8 WHERE project_name = 'Gamma';

ALTER TABLE users ADD COLUMN salt_hash VARCHAR(64);
UPDATE users SET salt_hash = 'random_string_123' WHERE user_id = 1;

ALTER TABLE user_profiles ADD COLUMN slack_username VARCHAR(50);
UPDATE user_profiles SET slack_username = '@john' WHERE user_id = 3;

ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
UPDATE projects SET geo_region = 'NA' WHERE project_name = 'Alpha';

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
UPDATE project_tasks SET dependency_task_id = 1 WHERE task_id = 2;

ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
UPDATE users SET notification_preference = FALSE WHERE username = 'viewer_user';

ALTER TABLE projects ADD COLUMN financial_code VARCHAR(20);
UPDATE projects SET financial_code = 'FIN-001' WHERE project_name = 'Alpha';

ALTER TABLE project_members ADD COLUMN training_status VARCHAR(30) DEFAULT 'None';
UPDATE project_members SET training_status = 'Complete' WHERE user_id = 1;

ALTER TABLE projects ADD COLUMN quality_gate_status VARCHAR(20) DEFAULT 'Open';
UPDATE projects SET quality_gate_status = 'Closed' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
UPDATE users SET mfa_enabled = TRUE WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
UPDATE project_tasks SET effort_estimate_days = 5 WHERE task_id = 3;

ALTER TABLE projects ADD COLUMN completion_percentage INTEGER DEFAULT 0;
UPDATE projects SET completion_percentage = 100 WHERE status = 'on-hold';

ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
UPDATE task_comments SET thread_root_id = 1 WHERE comment_id = 2;

ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
UPDATE users SET security_answer = 'placeholder' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER DEFAULT 30;
UPDATE projects SET review_cycle_days = 14 WHERE project_name = 'Epsilon';

ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET milestone_flag = TRUE WHERE task_id = 1;

ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
UPDATE users SET registration_ip = '127.0.0.1' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
UPDATE projects SET deployment_env = 'Production' WHERE project_name = 'Alpha';

ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
UPDATE project_members SET performance_rating = 5 WHERE user_id = 1;

ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(100);
UPDATE user_profiles SET personal_email = 'private@example.com' WHERE user_id = 3;

ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
UPDATE task_comments SET edit_history = 'Edited by Admin' WHERE comment_id = 1;

ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
UPDATE projects SET project_lead_id = 1 WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
UPDATE users SET password_reset_token = 'expired_token_123' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(50);
UPDATE projects SET stakeholder_group = 'Executive' WHERE project_name = 'Alpha';

ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
UPDATE project_tasks SET block_reason = 'Pending approval' WHERE task_id = 3;

ALTER TABLE user_profiles ADD COLUMN resume_pdf_ref VARCHAR(255);
UPDATE user_profiles SET resume_pdf_ref = '/files/resume_john.pdf' WHERE user_id = 3;

ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
UPDATE users SET login_attempts = 0 WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
UPDATE projects SET contract_id = 'C-789' WHERE project_name = 'Epsilon';

ALTER TABLE project_tasks ADD COLUMN owner_team VARCHAR(50);
UPDATE project_tasks SET owner_team = 'DevOps' WHERE task_id = 4;

ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(50);
UPDATE user_profiles SET office_location = 'New York HQ' WHERE user_id = 1;

ALTER TABLE projects ADD COLUMN project_color VARCHAR(10);
UPDATE projects SET project_color = '#FFFFFF' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER DEFAULT 30;
UPDATE users SET session_timeout_minutes = 60 WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN bug_reference_id VARCHAR(20);
UPDATE project_tasks SET bug_reference_id = 'BUG-99' WHERE task_id = 5;

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
UPDATE projects SET is_confidential = TRUE WHERE project_name = 'Delta';

ALTER TABLE users ADD COLUMN profile_theme_id INTEGER DEFAULT 1;
UPDATE users SET profile_theme_id = 2 WHERE username = 'dev_one';

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
UPDATE project_tasks SET is_billable = FALSE WHERE task_id = 3;

ALTER TABLE users ADD COLUMN temporary_access_flag BOOLEAN DEFAULT FALSE;
UPDATE users SET temporary_access_flag = TRUE WHERE username = 'contractor_a';

ALTER TABLE projects ADD COLUMN last_audit_date DATE;
UPDATE projects SET last_audit_date = '2024-01-01' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN organization_name VARCHAR(100);
UPDATE users SET organization_name = 'Global Corp' WHERE username = 'admin_user';

ALTER TABLE projects ADD COLUMN reporting_manager_id INTEGER;
UPDATE projects SET reporting_manager_id = 1 WHERE project_name = 'Beta';

ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
UPDATE user_profiles SET skills_list = 'SQL, Java, Python' WHERE user_id = 3;

ALTER TABLE projects ADD COLUMN project_phase VARCHAR(20);
UPDATE projects SET project_phase = 'Design' WHERE project_name = 'Beta';

ALTER TABLE users ADD COLUMN backup_email VARCHAR(100);
UPDATE users SET backup_email = 'admin_backup@example.com' WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN review_flag BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET review_flag = TRUE WHERE task_id = 4;

ALTER TABLE projects ADD COLUMN phase_start_date DATE;
UPDATE projects SET phase_start_date = '2024-01-01' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN custom_json_settings TEXT;
UPDATE users SET custom_json_settings = '{"font": "large"}' WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(20);
UPDATE project_tasks SET task_category = 'Infrastructure' WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN board_type VARCHAR(20);
UPDATE projects SET board_type = 'Kanban' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN two_factor_secret VARCHAR(100);
UPDATE users SET two_factor_secret = '12345' WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
UPDATE project_tasks SET test_coverage_pct = 95 WHERE task_id = 4;

ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
UPDATE projects SET risk_level = 'Low' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
UPDATE users SET force_password_change = TRUE WHERE username = 'viewer_user';

ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
UPDATE project_tasks SET subtask_count = 3 WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
UPDATE projects SET billing_cycle = 'Monthly' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN user_group_id INTEGER;
UPDATE users SET user_group_id = 1 WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
UPDATE project_tasks SET automation_script_path = '/scripts/run.sh' WHERE task_id = 4;

ALTER TABLE projects ADD COLUMN closure_reason TEXT;
UPDATE projects SET closure_reason = 'Completed on time' WHERE project_name = 'Alpha';

ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
UPDATE users SET last_password_change = CURRENT_TIMESTAMP WHERE username = 'admin_user'