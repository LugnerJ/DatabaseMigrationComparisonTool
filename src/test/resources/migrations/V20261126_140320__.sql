DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'verified'
);
CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    full_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(255),
    theme_preference VARCHAR(20) DEFAULT 'light',
    notification_enabled BOOLEAN DEFAULT TRUE
);
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    description TEXT,
    created_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    due_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    assigned_to INTEGER REFERENCES users(user_id),
    due_at TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE teams TO app_admin;
GRANT ALL PRIVILEGES ON TABLE team_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_editor;
GRANT SELECT, INSERT, UPDATE ON TABLE task_comments TO app_editor;
GRANT SELECT ON TABLE projects TO app_editor;
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_team ON projects(team_id);
CREATE INDEX idx_comments_task ON task_comments(task_id);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE profiles ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE teams ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@sys.local', 'hash_data_1');
INSERT INTO teams (team_name, created_by) VALUES ('Engineering', 1);
INSERT INTO projects (team_id, project_name, budget) VALUES (1, 'Cloud Migration', 50000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Setup Network', 'done');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup completed successfully.');
INSERT INTO team_members (team_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO profiles (user_id, full_name) VALUES (1, 'System Administrator');
INSERT INTO users (username, email, password_hash) VALUES ('editor_user', 'editor@sys.local', 'hash_data_2');
INSERT INTO teams (team_name, created_by) VALUES ('Design', 2);
INSERT INTO projects (team_id, project_name, budget) VALUES (2, 'New Brand Identity', 10000.00);
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Draft Logos', 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on sketches.');
INSERT INTO team_members (team_id, user_id, role) VALUES (2, 2, 'Designer');
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 2);
INSERT INTO profiles (user_id, full_name) VALUES (2, 'Creative Lead');
INSERT INTO users (username, email, password_hash) VALUES ('viewer_user', 'viewer@sys.local', 'hash_data_3');
INSERT INTO teams (team_name, created_by) VALUES ('Marketing', 1);
INSERT INTO projects (team_id, project_name, budget) VALUES (1, 'Q4 Campaign', 25000.00);
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Social Media Post', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Needs approval.');
INSERT INTO team_members (team_id, user_id, role) VALUES (3, 3, 'Analyst');
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);
INSERT INTO profiles (user_id, full_name) VALUES (3, 'Data Analyst');
COMMIT;