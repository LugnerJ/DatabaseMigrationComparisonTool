DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(50),
    department_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    client_name VARCHAR(255),
    project_code VARCHAR(20) UNIQUE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id),
    completed_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assignee ON tasks(assigned_to);
CREATE INDEX idx_comments_task ON task_comments(task_id);
INSERT INTO users (username, email, bio) VALUES ('admin_root', 'admin@sys.local', 'System Administrator');
INSERT INTO projects (project_name, start_date, project_code) VALUES ('Alpha Project', '2023-01-01', 'ALPH-001');
INSERT INTO tasks (project_id, title, description) VALUES (1, 'Initialize Database', 'Setup schemas and initial data');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Migration completed successfully');
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE tasks ADD COLUMN estimation_hours INTEGER;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN last_modified TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN theme_setting VARCHAR(50) DEFAULT 'light';
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN git_branch_name VARCHAR(255);
ALTER TABLE users ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_cost NUMERIC(12, 2);
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN stakeholder_info TEXT;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code CHAR(3);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE users ADD COLUMN signature_path TEXT;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN legacy_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_url TEXT;
ALTER TABLE users ADD COLUMN language_pref VARCHAR(10) DEFAULT 'en';
ALTER TABLE projects ADD COLUMN time_zone VARCHAR(100);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(10);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN original_due_date DATE;
ALTER TABLE users ADD COLUMN account_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(255);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN storage_bucket VARCHAR(255);
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN password_expiry DATE;
ALTER TABLE projects ADD COLUMN owner_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_summary TEXT;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE projects ADD COLUMN external_link TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN session_timeout INTEGER;
ALTER TABLE projects ADD COLUMN display_color VARCHAR(10);
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE users ADD COLUMN audit_logs_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN data_retention_period_days INTEGER;
ALTER TABLE tasks ADD COLUMN environment_scope VARCHAR(50);
ALTER TABLE users ADD COLUMN role_description TEXT;
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN source_module VARCHAR(100);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN support_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN target_release_version VARCHAR(50)