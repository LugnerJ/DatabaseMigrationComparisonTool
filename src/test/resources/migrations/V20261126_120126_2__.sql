DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    timezone VARCHAR(50) DEFAULT 'UTC',
    preferred_language VARCHAR(10) DEFAULT 'en',
    date_of_birth DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planning',
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'contributor',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    complexity_score INTEGER DEFAULT 0,
    labels VARCHAR(100)[],
    metadata_info TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Admin', 'Root' FROM users WHERE username = 'admin_user';
INSERT INTO projects (owner_id, title, start_date) SELECT user_id, 'Alpha Project', CURRENT_DATE FROM users WHERE username = 'admin_user';
INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Initial Setup', 'todo' FROM projects WHERE title = 'Alpha Project';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 1;
INSERT INTO users (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_03', 'dev03@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_04', 'dev04@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_05', 'dev05@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_06', 'dev06@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_07', 'dev07@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_08', 'dev08@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_09', 'dev09@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_10', 'dev10@example.com');
INSERT INTO projects (owner_id, title, start_date) SELECT user_id, 'Beta Project', CURRENT_DATE FROM users WHERE username = 'dev_user_01';
INSERT INTO projects (owner_id, title, start_date) SELECT user_id, 'Gamma Project', CURRENT_DATE FROM users WHERE username = 'dev_user_02';
INSERT INTO projects (owner_id, title, start_date) SELECT user_id, 'Delta Project', CURRENT_DATE FROM users WHERE username = 'dev_user_03';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'manager' FROM projects p, users u WHERE p.title = 'Beta Project' AND u.username = 'dev_user_01';
INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Task 1', 'done' FROM projects WHERE title = 'Beta Project';
INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Task 2', 'todo' FROM projects WHERE title = 'Beta Project';
INSERT INTO project_tasks (project_id, title, status) SELECT project_id, 'Task 3', 'in-progress' FROM projects WHERE title = 'Beta Project';
ALTER TABLE user_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE user_profiles ADD COLUMN badge_count INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN social_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'internal';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'member' FROM projects p, users u WHERE p.title = 'Gamma Project' AND u.username = 'dev_user_04';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'member' FROM projects p, users u WHERE p.title = 'Gamma Project' AND u.username = 'dev_user_05';
INSERT INTO project_members (project_id, user_id, role) SELECT p.project_id, u.user_id, 'member' FROM projects p, users u WHERE p.title = 'Gamma Project' AND u.username = 'dev_user_06';
UPDATE project_tasks SET status = 'completed' WHERE title LIKE 'Task%';
UPDATE users SET account_status = 'verified' WHERE username LIKE 'dev%';
UPDATE projects SET status = 'active' WHERE status = 'planning';
DELETE FROM project_tasks WHERE status = 'todo' AND title = 'Task 2';
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN last_reviewed TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);
ALTER TABLE users ADD COLUMN security_answer VARCHAR(255);
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE users ADD COLUMN subscription_type VARCHAR(20) DEFAULT 'free';
ALTER TABLE users ADD COLUMN billing_cycle_start DATE;
ALTER TABLE projects ADD COLUMN server_cluster_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN team_size_limit INTEGER DEFAULT 50;
ALTER TABLE projects ADD COLUMN allow_external_guests BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(50);
ALTER TABLE users ADD COLUMN display_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN modified_by INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN audit_log_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN profile_picture_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_type VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_completeness_percent INTEGER;
ALTER TABLE user_profiles ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN github_url VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN twitter_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN cost_center_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE users ADD COLUMN email_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;
ALTER TABLE projects ADD COLUMN document_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_spent_total_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN skill_tags VARCHAR(100)[];
ALTER TABLE users ADD COLUMN registration_source VARCHAR(50)