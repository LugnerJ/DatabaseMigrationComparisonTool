DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS teams;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL,
    department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    team_id INTEGER REFERENCES teams(team_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER DEFAULT 100
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON teams TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer;
GRANT SELECT ON teams TO developer;
GRANT SELECT ON team_members TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@org.com', 'System', 'Admin');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_one', 'dev1@org.com', 'John', 'Doe');
INSERT INTO teams (team_name, department) VALUES ('Engineering', 'R&D');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Project', 50000.00, 'active');
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize schema structure', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Refactor Queries', 'Optimize performance', 4);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Documentation', 'Write technical specs', 3);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Working on query indexing');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 1, 'Needs more detail');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Verified constraints');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Good progress');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Draft finished');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Closing issue');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 1, 'Reviewed PR');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Pending merge');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Archived');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Confirmed');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 1, 'Validated');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 2, 50);
INSERT INTO team_members (team_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO team_members (team_id, user_id, role) VALUES (1, 2, 'Member');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE team_members ADD COLUMN reports_to INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE teams ADD COLUMN office_location VARCHAR(100)