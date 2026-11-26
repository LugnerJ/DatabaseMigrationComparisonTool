DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(100),
    department VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(task_id),
    author_id INT NOT NULL REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    permission_level INT DEFAULT 1
);

GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON team_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.local', 'System Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Project', 'Database schema migration', 5000.00, 'active');
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Initial Schema Setup', 5, 20);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started the migration process.');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE users ADD COLUMN preferences_theme VARCHAR(20) DEFAULT 'light';
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN twitter_handle VARCHAR(50);
ALTER TABLE users ADD COLUMN linkedin_url TEXT;
ALTER TABLE users ADD COLUMN github_url TEXT;
ALTER TABLE users ADD COLUMN skype_id VARCHAR(50);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN confluence_url TEXT;
ALTER TABLE projects ADD COLUMN document_folder_path TEXT;

ALTER TABLE tasks ADD COLUMN status VARCHAR(50) DEFAULT 'open';
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_score INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_id INT;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE tasks ADD COLUMN labels TEXT[];
ALTER TABLE tasks ADD COLUMN work_log_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_updated_by INT;
ALTER TABLE tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;

ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN evaluation_score INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shadow_user_id INT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_read_only BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_project_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_task_comments_author ON task_comments(author_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id)