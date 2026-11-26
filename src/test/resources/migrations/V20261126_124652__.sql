DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS report_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    full_name VARCHAR(200),
    bio TEXT
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    department VARCHAR(100),
    role_title VARCHAR(100),
    joining_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE report_user;

CREATE USER manager_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO manager_admin;
GRANT developer_role TO dev_user_01;
GRANT report_user TO reporter_01;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO manager_role;
GRANT SELECT, INSERT ON TABLE task_comments TO manager_role;
GRANT SELECT ON TABLE users_profiles TO manager_role;

GRANT SELECT, UPDATE ON TABLE tasks TO developer_role;
GRANT SELECT ON TABLE projects TO developer_role;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_role;

GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE tasks TO report_user;
GRANT SELECT ON TABLE task_comments TO report_user;
GRANT SELECT ON TABLE team_members TO report_user;
GRANT SELECT ON TABLE project_assignments TO report_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN category_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sensitivity_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN audit_log_enabled BOOLEAN DEFAULT FALSE;

ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;

ALTER TABLE users_profiles ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN password_expiry_date DATE;
ALTER TABLE users_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;

INSERT INTO users_profiles (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Initial database setup', 50000.00, 'ACTIVE');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Create Schema', 1);

UPDATE projects SET status = 'IN_PROGRESS' WHERE name = 'Migration Alpha';
UPDATE tasks SET priority = 2 WHERE title = 'Create Schema';
UPDATE users_profiles SET is_active = TRUE WHERE username = 'admin_user';

-- End of migration script for Postgres 16 compliance