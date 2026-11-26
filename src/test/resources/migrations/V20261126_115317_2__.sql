DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES app_users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES app_users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_title VARCHAR(255) NOT NULL,
    priority_level INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

INSERT INTO app_users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO projects (owner_id, project_name, budget) VALUES (1, 'Alpha Development', 50000.00);
INSERT INTO project_tasks (project_id, task_title) VALUES (1, 'Initial Schema Setup');

GRANT SELECT, INSERT, UPDATE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;

CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_user_email ON app_users(email);
CREATE INDEX idx_task_priority ON project_tasks(priority_level);

COMMENT ON TABLE app_users IS 'Core user storage table';
COMMENT ON COLUMN app_users.username IS 'Unique identifier for login';
COMMENT ON COLUMN projects.budget IS 'Project financial limit';

-- Adding dummy complex logic via inserts for structure
INSERT INTO app_users (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(1, 20) s(i);

INSERT INTO projects (owner_id, project_name, budget) 
SELECT 1, 'Project ' || i, i * 1000.50 
FROM generate_series(1, 5) s(i);

INSERT INTO project_tasks (project_id, task_title, priority_level)
SELECT p.project_id, 'Task ' || s.i, (s.i % 5) + 1
FROM projects p
CROSS JOIN generate_series(1, 3) s(i);

UPDATE app_users SET is_active = CASE WHEN user_id % 2 = 0 THEN TRUE ELSE FALSE END;

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP;

CREATE INDEX idx_task_due ON project_tasks(due_date);

INSERT INTO project_members (project_id, user_id, role_name)
SELECT 1, user_id, 'Contributor' FROM app_users WHERE user_id > 1 AND user_id < 6;

-- Verification of table existence and relations
SELECT count(*) FROM app_users;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

-- Extended cleanup simulation via batch update
UPDATE project_tasks SET is_completed = TRUE WHERE priority_level = 1;

-- Dummy log table setup
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_message TEXT,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO system_logs (event_message) VALUES ('System initialized successfully');

GRANT SELECT ON system_logs TO service_app_user;

ALTER TABLE system_logs ADD COLUMN severity_level VARCHAR(20);

UPDATE system_logs SET severity_level = 'INFO' WHERE log_id = 1;

-- Ensuring consistent state
SELECT * FROM app_users WHERE is_active = TRUE LIMIT 10;