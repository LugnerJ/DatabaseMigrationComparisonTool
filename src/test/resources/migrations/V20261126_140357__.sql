DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'unverified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    complexity_score INTEGER DEFAULT 0,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_milestone BOOLEAN DEFAULT FALSE
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;

GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE user_profiles_profile_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_membership_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_projects_owner_id ON projects(owner_id);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);

INSERT INTO users (username, email, account_status) VALUES ('admin_user', 'admin@system.com', 'active');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'System', 'Admin' FROM users WHERE username = 'admin_user';

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(30);

INSERT INTO projects (owner_id, project_name, description, budget, status) 
SELECT user_id, 'Primary Migration Project', 'Initial database setup', 10000.00, 'active' FROM users WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) 
SELECT project_id, 'Initialize Schema', 5, 20 FROM projects WHERE project_name = 'Primary Migration Project';

INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) 
SELECT project_id, 'Setup Roles', 2, 5 FROM projects WHERE project_name = 'Primary Migration Project';

INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) 
SELECT project_id, 'Configure Indices', 3, 8 FROM projects WHERE project_name = 'Primary Migration Project';

INSERT INTO project_tasks (project_id, title, complexity_score, estimated_hours) 
SELECT project_id, 'Data Seeding', 4, 10 FROM projects WHERE project_name = 'Primary Migration Project';

UPDATE users SET last_updated = CURRENT_TIMESTAMP WHERE username = 'admin_user';

ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ALTER COLUMN severity_level SET DEFAULT 'medium';
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN permissions_mask INTEGER DEFAULT 0;

INSERT INTO users (username, email, account_status) VALUES ('dev_user_01', 'dev01@company.com', 'active');
INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Developer', 'One' FROM users WHERE username = 'dev_user_01';

INSERT INTO project_members (project_id, user_id, role) 
SELECT p.project_id, u.user_id, 'contributor' FROM projects p, users u WHERE p.project_name = 'Primary Migration Project' AND u.username = 'dev_user_01';

ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255)[];

ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;