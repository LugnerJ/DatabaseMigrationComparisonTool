DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'planned',
    priority INTEGER DEFAULT 0
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    progress INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    target_table VARCHAR(50),
    user_id INTEGER,
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_type VARCHAR(50),
    allocation_percentage INTEGER DEFAULT 100
);
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
INSERT INTO users (username, email, full_name, department, role_level) VALUES ('admin_user', 'admin@org.com', 'System Administrator', 'IT', 10);
INSERT INTO users (username, email, full_name, department, role_level) VALUES ('dev_user', 'dev@org.com', 'Developer User', 'Engineering', 1);
INSERT INTO projects (project_name, description, budget, manager_id, status) VALUES ('Migration Alpha', 'Database Migration Project', 50000.00, 1, 'active');
INSERT INTO projects (project_name, description, budget, manager_id, status) VALUES ('System Beta', 'Frontend Overhaul', 25000.00, 1, 'planned');
INSERT INTO tasks (project_id, title, description, assigned_to, progress) VALUES (1, 'Schema Design', 'Create the database schema', 2, 50);
INSERT INTO tasks (project_id, title, description, assigned_to, progress) VALUES (1, 'Data Import', 'Load initial records', 2, 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Working on tables');
INSERT INTO project_assignments (project_id, user_id, assignment_type, allocation_percentage) VALUES (1, 2, 'Lead Developer', 100);
INSERT INTO audit_logs (action_type, target_table, user_id, details) VALUES ('CREATE', 'users', 1, 'User created');
INSERT INTO audit_logs (action_type, target_table, user_id, details) VALUES ('CREATE', 'projects', 1, 'Project Alpha initialized');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown';
ALTER TABLE tasks ALTER COLUMN progress SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE task_comments ALTER COLUMN posted_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_logs ALTER COLUMN log_timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 100;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE project_members ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN attachments BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE users ADD COLUMN birthday DATE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users ADD COLUMN skype_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN license_key VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE audit_logs ADD COLUMN status_code INTEGER;