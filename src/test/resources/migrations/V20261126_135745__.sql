DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    client_name VARCHAR(255),
    internal_code VARCHAR(50) UNIQUE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    due_date DATE,
    assigned_to_user_id INTEGER REFERENCES users_profiles(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users_profiles (username, email, profile_bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users_profiles (username, email, profile_bio) VALUES ('dev_one', 'dev1@example.com', 'Senior Developer');
INSERT INTO projects (title, internal_code, budget) VALUES ('Migration Project', 'MIG-001', 50000.00);
INSERT INTO project_tasks (project_id, title, assigned_to_user_id) VALUES (1, 'Initialize Database', 2);
INSERT INTO task_comments (task_id, author_user_id, comment_text) VALUES (1, 2, 'Initial commit of schema structures.');
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN failed_login_count INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN department_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN data_retention_period INTEGER;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN session_timeout_mins INTEGER;
ALTER TABLE users_profiles ADD COLUMN password_expiry_days INTEGER;
ALTER TABLE users_profiles ADD COLUMN primary_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN doc_reference_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mention_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_reference VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN availability_calendar_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);