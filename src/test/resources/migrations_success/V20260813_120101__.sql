DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS audit_manager;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    status VARCHAR(50) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255),
    priority INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    details TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_app;
GRANT SELECT ON system_logs TO audit_manager;

INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (title, description, budget, manager_id) 
VALUES ('Core Infrastructure', 'Cloud Migration Phase 1', 500000.00, 1);
INSERT INTO project_tasks (project_id, title, priority, deadline) 
VALUES (1, 'Setup VPC', 1, CURRENT_TIMESTAMP + INTERVAL '7 days');
INSERT INTO system_logs (event_type, details) VALUES ('INIT', 'Initial database migration sequence completed successfully');

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(20);

UPDATE projects SET budget = budget * 1.10 WHERE project_id = 1;
UPDATE user_profiles SET status = 'verified' WHERE username = 'admin_user';

INSERT INTO system_logs (event_type, details) VALUES ('UPDATE', 'Schema structure updated via migration script v1.0.1');

CREATE INDEX idx_project_tasks_assigned ON project_tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_user_profiles_email ON user_profiles(email);

INSERT INTO system_logs (event_type, details) VALUES ('INDEX', 'Performance indices generated for optimized lookups');

ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;

INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 1, 'Lead', 40);

INSERT INTO system_logs (event_type, details) VALUES ('MEMBER_ADD', 'Added initial project lead to system');

ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 5;

INSERT INTO system_logs (event_type, details) VALUES ('COMPLETION', 'Complex migration sequence finalized for PostgreSQL 16 environment');