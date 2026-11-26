DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS editor_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    preferences JSON,
    bio TEXT,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    role VARCHAR(50)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    team_name VARCHAR(100),
    joined_date DATE,
    rank_level INTEGER,
    access_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    is_public BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    assigned_to INTEGER REFERENCES users(user_id),
    category VARCHAR(50),
    tags TEXT[]
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO editor_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO editor_user;
GRANT SELECT ON projects TO editor_user;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@sys.local', 'superuser');
INSERT INTO users (username, email, role) VALUES ('editor1', 'editor1@sys.local', 'editor');
INSERT INTO projects (name, description, budget, status, project_code) VALUES ('Alpha', 'Core System', 10000.00, 'active', 'A01');
INSERT INTO projects (name, description, budget, status, project_code) VALUES ('Beta', 'Module B', 5000.00, 'planning', 'B02');
INSERT INTO tasks (project_id, title, priority, category) VALUES (1, 'Setup DB', 1, 'Infrastructure');
INSERT INTO tasks (project_id, title, priority, category) VALUES (1, 'Auth Module', 2, 'Backend');
INSERT INTO tasks (project_id, title, priority, category) VALUES (2, 'Design API', 1, 'Design');
INSERT INTO tasks (project_id, title, priority, category) VALUES (2, 'Integration', 3, 'Backend');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Reviewing requirements');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for schema finalization');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Assistant');
INSERT INTO team_members (user_id, team_name, rank_level) VALUES (1, 'AlphaTeam', 10);
INSERT INTO team_members (user_id, team_name, rank_level) VALUES (2, 'BetaTeam', 5);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN complexity INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(500);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(500);
ALTER TABLE users ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE team_members ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users RENAME COLUMN bio TO profile_description;
ALTER TABLE projects RENAME COLUMN description TO long_description;
ALTER TABLE tasks RENAME COLUMN completed TO is_completed;
ALTER TABLE task_comments RENAME COLUMN comment_text TO body;
ALTER TABLE projects ADD COLUMN last_review_date DATE;
ALTER TABLE users ADD COLUMN registration_ip VARCHAR(45);
ALTER TABLE tasks ADD COLUMN verification_code VARCHAR(100);
ALTER TABLE team_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assignment_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(512);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE team_members ADD COLUMN working_hours_weekly NUMERIC(5,2);
ALTER TABLE project_assignments ADD COLUMN approved_by_id INTEGER;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN security_questions JSON;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(50);
ALTER TABLE tasks ADD COLUMN platform VARCHAR(50);
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN logs_path VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN metadata JSON;
ALTER TABLE project_assignments ADD COLUMN status_history TEXT;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN access_logs TEXT;
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN duration_days INTEGER;