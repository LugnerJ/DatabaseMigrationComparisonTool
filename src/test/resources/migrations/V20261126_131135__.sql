DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role VARCHAR(20) DEFAULT 'user'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(50),
    office_location VARCHAR(50),
    phone_number VARCHAR(20),
    linkedin_url VARCHAR(200),
    github_url VARCHAR(200),
    avatar_url VARCHAR(255)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(100),
    internal_code VARCHAR(20),
    is_confidential BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(150) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'todo',
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    tags TEXT[],
    created_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    visibility_level VARCHAR(20) DEFAULT 'public'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_task_comments_task_id ON task_comments(task_id);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('alice', 'alice@corp.com', 'manager');
INSERT INTO users (username, email, role) VALUES ('bob', 'bob@corp.com', 'developer');

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha migration', 50000.00, 'active');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta deployment', 75000.00, 'active');

INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initial Setup', 'in-progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Database Design', 'todo');

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Alice', 'Smith');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Bob', 'Jones');

INSERT INTO project_assignments (project_id, user_id, role_in_project, is_lead) VALUES (1, 2, 'Project Manager', TRUE);
INSERT INTO project_assignments (project_id, user_id, role_in_project, is_lead) VALUES (1, 3, 'Developer', FALSE);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial commit done.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Reviewing the schema now.');

ALTER TABLE projects ADD COLUMN version INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'medium';
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;