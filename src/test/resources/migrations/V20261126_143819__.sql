DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    full_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    birth_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_id INTEGER REFERENCES tasks(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_user;

INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@example.com', 'hash1');
INSERT INTO users (username, email, password_hash) VALUES ('regular_user', 'user@example.com', 'hash2');

INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Alpha Project', 'Initial development', 10000.00, 'active');
INSERT INTO projects (owner_id, title, description, budget, status) VALUES (1, 'Beta Project', 'Research phase', 5000.00, 'pending');

INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup DB', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Write Docs', 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Starting work on DB');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Need this completed by Friday');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN permissions_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN social_link VARCHAR(255);
ALTER TABLE users ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_factor REAL DEFAULT 1.0;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN access_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN secret_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE profiles ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE users ADD COLUMN internal_id INTEGER;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_ref VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN sentiment_score REAL DEFAULT 0.0;
ALTER TABLE profiles ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE users ADD COLUMN account_expiry DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN author_ip VARCHAR(45);
ALTER TABLE profiles ADD COLUMN font_size INTEGER DEFAULT 12;
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN newsletter_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_pct REAL DEFAULT 0.0;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE task_comments ADD COLUMN original_text TEXT;
ALTER TABLE profiles ADD COLUMN bio_length_limit INTEGER DEFAULT 500;
ALTER TABLE users ADD COLUMN group_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_org VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE profiles ADD COLUMN signature_text TEXT;
ALTER TABLE users ADD COLUMN mfa_secret VARCHAR(100);
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN meta_data TEXT;
ALTER TABLE profiles ADD COLUMN notification_pref JSON DEFAULT '{}';
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_number SERIAL;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE profiles ADD COLUMN display_mode VARCHAR(20);
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN automation_script TEXT;
ALTER TABLE task_comments ADD COLUMN display_order INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN profile_picture_hash VARCHAR(64);
ALTER TABLE users ADD COLUMN preferred_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN total_tasks_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN status_message VARCHAR(255);
ALTER TABLE users ADD COLUMN sign_up_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reported_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN country_code VARCHAR(10);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE task_comments ADD COLUMN edit_reason VARCHAR(255);
ALTER TABLE profiles ADD COLUMN profile_color_code VARCHAR(7);
ALTER TABLE users ADD COLUMN session_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE profiles ADD COLUMN user_reputation INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN profile_completion_score REAL DEFAULT 0.0;
ALTER TABLE projects ADD COLUMN resource_allocation JSON DEFAULT '{}';
ALTER TABLE tasks ADD COLUMN expected_outcome TEXT;
ALTER TABLE task_comments ADD COLUMN content_type VARCHAR(50);
ALTER TABLE profiles ADD COLUMN achievement_badges TEXT;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN integration_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE task_comments ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE profiles ADD COLUMN last_sync_date TIMESTAMP;
ALTER TABLE users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN audit_log_id INTEGER;
ALTER TABLE profiles ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN user_role_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE tasks ADD COLUMN completion_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN external_id_map JSON DEFAULT '{}'