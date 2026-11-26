DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_editor;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    failed_login_attempts INT DEFAULT 0,
    is_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL,
    social_security_token VARCHAR(255),
    security_question VARCHAR(255),
    security_answer VARCHAR(255),
    mfa_enabled BOOLEAN DEFAULT FALSE,
    mfa_secret VARCHAR(100),
    last_password_change TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    website_url VARCHAR(500),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    birth_date DATE,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2) DEFAULT 0.00,
    start_date DATE,
    end_date DATE,
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    version_code INT DEFAULT 1,
    repository_url VARCHAR(500),
    documentation_url VARCHAR(500),
    priority_label VARCHAR(20),
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(id),
    title VARCHAR(200) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0,
    actual_hours INT DEFAULT 0,
    category VARCHAR(50),
    task_type VARCHAR(50),
    severity_level INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    verification_status VARCHAR(50),
    peer_reviewer_id INT REFERENCES users(id),
    sprint_id INT,
    story_points INT DEFAULT 0
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INT DEFAULT 1,
    access_key VARCHAR(100)
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO app_manager;
GRANT SELECT, UPDATE ON users TO app_editor;
GRANT SELECT, UPDATE ON user_profiles TO app_editor;
GRANT SELECT, UPDATE ON projects TO app_editor;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_editor;
GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_tasks TO readonly_user;
GRANT SELECT ON project_memberships TO readonly_user;

INSERT INTO users (username, email, password_hash) VALUES ('admin_user', 'admin@sys.local', 'initial_hash_val');
INSERT INTO projects (owner_id, name, description) VALUES (1, 'Alpha Project', 'Core development project');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Initialize Schema', 'Initial database setup');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_memberships (project_id, user_id, role) VALUES (1, 1, 'owner');

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_profiles_user ON user_profiles(user_id);
CREATE INDEX idx_memberships_user ON project_memberships(user_id);
CREATE INDEX idx_memberships_project ON project_memberships(project_id);

INSERT INTO users (username, email, password_hash) VALUES ('test_user_01', 'test1@test.com', 'pwd');
INSERT INTO users (username, email, password_hash) VALUES ('test_user_02', 'test2@test.com', 'pwd');
INSERT INTO users (username, email, password_hash) VALUES ('test_user_03', 'test3@test.com', 'pwd');
INSERT INTO projects (owner_id, name) VALUES (2, 'Beta Project');
INSERT INTO projects (owner_id, name) VALUES (3, 'Gamma Project');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task A');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Task B');
INSERT INTO project_tasks (project_id, title) VALUES (3, 'Task C');
INSERT INTO project_memberships (project_id, user_id) VALUES (2, 2);
INSERT INTO project_memberships (project_id, user_id) VALUES (3, 3);

UPDATE project_tasks SET category = 'Backend' WHERE title = 'Task C';
DELETE FROM project_tasks WHERE title = 'Task C';
DELETE FROM project_memberships WHERE user_id = 3;
DELETE FROM projects WHERE name = 'Gamma Project';
DELETE FROM users WHERE username = 'test_user_03';

UPDATE users SET login_count = login_count + 1 WHERE username = 'test_user_01';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'test_user_01';
UPDATE projects SET budget = 50000.00 WHERE name = 'Alpha Project';
UPDATE projects SET budget = 12000.50 WHERE name = 'Beta Project';
UPDATE user_profiles SET city = 'New York', country = 'USA', phone_number = '555-0199', address_line1 = '123 Main St', postal_code = '10001' WHERE user_id = 1;
UPDATE users SET mfa_enabled = TRUE WHERE username = 'admin_user';
UPDATE projects SET is_archived = FALSE WHERE name = 'Alpha Project';
UPDATE project_tasks SET story_points = 5 WHERE title = 'Task A';
UPDATE project_tasks SET story_points = 3 WHERE title = 'Task B';
UPDATE projects SET priority_label = 'High' WHERE name = 'Alpha Project';
UPDATE projects SET priority_label = 'Medium' WHERE name = 'Beta Project'