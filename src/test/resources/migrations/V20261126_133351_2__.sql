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
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    full_name VARCHAR(255),
    bio TEXT,
    location VARCHAR(100),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    hours_allocated INTEGER,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_members_project_id ON project_members(project_id);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO profiles (user_id, full_name) VALUES (1, 'System Administrator');
INSERT INTO projects (project_name, status) VALUES ('Initial Migration Project', 'active');
INSERT INTO tasks (project_id, title) VALUES (1, 'Initialize Database Schemas');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Starting migration scripts.');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE profiles ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE profiles ADD COLUMN nickname VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN cost_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE profiles ADD COLUMN social_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN region VARCHAR(100);
ALTER TABLE tasks ADD COLUMN visibility VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE profiles ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE profiles ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN effort_estimate INTEGER;
ALTER TABLE task_comments ADD COLUMN flag_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN display_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN deadline_critical BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_comment_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE profiles ADD COLUMN theme_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE users ADD COLUMN lockout_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE profiles ADD COLUMN language_proficiency VARCHAR(50);
ALTER TABLE projects ADD COLUMN site_location VARCHAR(255);
ALTER TABLE tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN manager_notes TEXT;
ALTER TABLE users ADD COLUMN ip_whitelist TEXT;
ALTER TABLE profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER;
ALTER TABLE users ADD COLUMN session_timeout INTEGER;
ALTER TABLE profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_assignments ADD COLUMN project_role_id INTEGER;
ALTER TABLE users ADD COLUMN security_question TEXT;
ALTER TABLE profiles ADD COLUMN signature TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN task_list_id INTEGER;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(50);
ALTER TABLE profiles ADD COLUMN notification_pref TEXT;
ALTER TABLE projects ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archiver_id INTEGER;
ALTER TABLE task_comments ADD COLUMN sender_host VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50)