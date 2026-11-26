DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_role;
CREATE USER app_user_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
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
    birth_date DATE,
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON users TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_role;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Database overhaul', 50000.00);
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Schema design');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Data migration');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Performance tuning');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Documentation');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'QA Testing');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Deployment');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Security Audit');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Backup');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Cleanup');
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Archiving');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN website_url TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN financial_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE users ADD COLUMN status_msg VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN sprint_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dev_notes TEXT;
ALTER TABLE projects ADD COLUMN impact_assessment TEXT;
ALTER TABLE user_profiles ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE users ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN board_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_access_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN nationality VARCHAR(50);
ALTER TABLE users ADD COLUMN user_role_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN renewal_date DATE;
ALTER TABLE project_assignments ADD COLUMN department_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN access_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE user_profiles ADD COLUMN home_phone VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_contact_method VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE projects ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP;
ALTER TABLE users ADD COLUMN signature_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN license_number VARCHAR(50);
ALTER TABLE users ADD COLUMN active_session_count INTEGER DEFAULT 0;